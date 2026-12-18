"""Checks that scenarios still work, against a running lab:  python3 backend/tools/nightly_scenarios.py

For each scenario in the sample it runs setup.sh through env:8000, then check.sh through
checker:8000, and reports

 - setup errors and setup timeouts,
 - checks that error, or that PASS on the untouched state (the task would be solved before
   the learner did anything).

It does not solve anything. Where question.md has a solution that a script could run as it
stands, that is counted, not run: a solution is prose around commands, and guessing at one
would report problems of the guess. It never changes a scenario.

The lab is the compose project in $SMOKE_PROJECT (see nightly_scenarios.sh). Writes the
summary to $GITHUB_STEP_SUMMARY, and the issue text to --report.
"""
import argparse
import datetime
import json
import os
import random
import re
import subprocess
import sys
import time

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
sys.path.insert(0, os.path.join(REPO, "backend"))
from paths import QUESTION_ID, category_dir  # noqa: E402

QUESTIONS = os.path.join(REPO, "questions")
EVERY = ("ckad", "lfcs", "sc104")  # all of these; CKA is sampled
SETUP_TIMEOUT = 660  # env gives up after 600s
CHECK_TIMEOUT = 150  # checker gives up after 120s
READY_TIMEOUT = 900
TITLE = "Nightly scenario check"

# Commands that need a person at the keyboard: a solution using them can't be run as it stands.
INTERACTIVE = re.compile(r"(^|[\s;&|(])(vim?|nano|emacs|less|more|top|watch|kubectl\s+edit|crictl\s+attach|"
                         r"kubectl\s+exec\s+-\S*i\S*t|kubectl\s+exec\s+-\S*t\S*i)(\s|$)", re.M)
PLACEHOLDER = re.compile(r"<[a-z][a-z0-9 _-]*>|\.\.\.|\bTODO\b|\bxxx\b", re.I)


def hands_on(index, root=QUESTIONS):
    """[(exam, id, directory)] of the questions with both a setup.sh and a check.sh."""
    found = []
    for q in index:
        match = QUESTION_ID.fullmatch(q.get("id", ""))
        if not match:
            continue
        directory = os.path.join(root, category_dir(q["exam"], match[1]), q["id"])
        if all(os.path.isfile(os.path.join(directory, name)) for name in ("setup.sh", "check.sh")):
            found.append((q["exam"], q["id"], directory))
    return found


def select(entries, seed, sample=40):
    """Every ckad, lfcs and sc104 scenario, and `sample` random CKA ones (not the mock exams)."""
    cka = sorted(e for e in entries if e[0] == "cka" and f"{os.sep}scenarios{os.sep}" in e[2])
    chosen = random.Random(seed).sample(cka, min(sample, len(cka)))
    return sorted(chosen) + sorted(e for e in entries if e[0] in EVERY)


def runnable_solution(question_md):
    """The script of the "Show solution" block if it could be run as it stands, else None.

    Runnable means: one or more bash blocks and nothing in them that needs a person (an
    editor, a pager, an interactive shell) or fills in a value (<placeholder>, ...)."""
    for details in re.findall(r"<details>(.*?)</details>", question_md, re.S):
        summary = re.search(r"<summary>(.*?)</summary>", details, re.S)
        if not summary or "solution" not in summary[1].lower():
            continue
        blocks = re.findall(r"```(\w*)\n(.*?)```", details, re.S)
        if not blocks or any(lang not in ("bash", "sh", "shell") for lang, _ in blocks):
            return None
        script = "\n".join(body for _, body in blocks)
        if not script.strip() or INTERACTIVE.search(script) or PLACEHOLDER.search(script):
            return None
        return script
    return None


class Lab:
    """The services of a compose project, reached from its frontend container, which is on
    the networks of both env and checker."""

    def __init__(self, project):
        self.project = project

    def request(self, url, post=False, timeout=30):
        cmd = ["docker", "compose", "-p", self.project, "-f", os.path.join(REPO, "docker-compose.yml"),
               "exec", "-T", "frontend", "wget", "-q", "-O", "-", "-T", str(timeout)]
        cmd += ["--post-data="] if post else []
        # busybox wget drops the body of an HTTP error status (409 busy, 404): only 200s are read.
        cmd.append(url)
        try:
            done = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout + 30)
        except subprocess.TimeoutExpired:
            return None, "timed out"
        if done.returncode:
            return None, (done.stderr or done.stdout).strip()[-500:] or f"wget exited {done.returncode}"
        try:
            return json.loads(done.stdout), ""
        except ValueError:
            return None, f"not JSON: {done.stdout[:200]}"

    def status(self):
        body, _ = self.request("http://env:8000/api/env/status", timeout=20)
        return body

    def wait_ready(self, seconds=READY_TIMEOUT):
        """Keeps the environment awake and waits for it to be ready. Resets it once if it errors."""
        deadline = time.monotonic() + seconds
        reset = False
        while time.monotonic() < deadline:
            self.request("http://env:8000/api/env/lease/nightly", post=True, timeout=20)
            state = (self.status() or {}).get("state")
            if state == "ready":
                return True
            if state == "error" and not reset:
                reset = True
                self.request("http://env:8000/api/env/reset", post=True, timeout=20)
            time.sleep(5)
        return False


def run_one(lab, exam, qid):
    """{"id", "exam", "outcome", "detail", "seconds"}. Outcome: ok, setup-error, setup-timeout,
    check-error, check-passes-untouched, infrastructure."""
    began = time.monotonic()
    result = {"id": qid, "exam": exam, "outcome": "ok", "detail": ""}

    def done(outcome, detail=""):
        result.update(outcome=outcome, detail=detail, seconds=round(time.monotonic() - began))
        return result

    if not lab.wait_ready():
        return done("infrastructure", "the environment was not ready after 15 minutes")
    body, err = lab.request(f"http://env:8000/api/env/prepare/{qid}", post=True, timeout=SETUP_TIMEOUT)
    if body is None:
        return done("setup-timeout" if err == "timed out" else "setup-error", err)
    if not body.get("ok"):
        output = body.get("output", "")
        outcome = "setup-timeout" if "timed out" in output.lower() else "setup-error"
        return done(outcome, output[-1500:])
    body, err = lab.request(f"http://checker:8000/api/check/{qid}", post=True, timeout=CHECK_TIMEOUT)
    if body is None:
        return done("check-error", err)
    if body.get("error"):
        return done("check-error", str(body["error"])[-1500:])
    if body.get("passed"):
        return done("check-passes-untouched", "check.sh passes before the task is done")
    return done("ok")


def render(results, meta):
    failed = [r for r in results if r["outcome"] != "ok"]
    lines = [f"## {TITLE}", "",
             f"{meta['when']} · commit `{meta['commit']}` · sample seed `{meta['seed']}`", "",
             f"**{len(results)} scenarios run, {len(failed)} failed.**"
             + (f" {meta['not_run']} not run (time budget or lost environment)." if meta["not_run"] else ""), "",
             f"- Unsolved state fails its check: {len(results) - len(failed)} of {len(results)}",
             f"- Scenarios whose question.md has no solution a script could run as it stands: "
             f"{meta['no_solution']} of {meta['selected']} (so none was solved, only the unsolved half is checked)", ""]
    by_exam = {}
    for r in results:
        by_exam.setdefault(r["exam"], [0, 0])
        by_exam[r["exam"]][0] += 1
        by_exam[r["exam"]][1] += r["outcome"] != "ok"
    lines += ["| Exam | Run | Failed |", "|---|---|---|"]
    lines += [f"| {exam} | {run} | {bad} |" for exam, (run, bad) in sorted(by_exam.items())]
    if failed:
        lines += ["", "### Failures", ""]
        for r in failed:
            lines += [f"<details><summary><code>{r['id']}</code> ({r['exam']}): {r['outcome']}</summary>", "",
                      "```", (r["detail"] or "(no output)").strip()[-1200:], "```", "", "</details>"]
    return "\n".join(lines) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--project", default=os.environ.get("SMOKE_PROJECT", ""))
    parser.add_argument("--seed", default=datetime.date.today().isoformat())
    parser.add_argument("--sample", type=int, default=40, help="how many CKA scenarios")
    parser.add_argument("--budget-minutes", type=int, default=300)
    parser.add_argument("--only", help="comma-separated ids to run instead of the sample")
    parser.add_argument("--report", default="nightly-report.md")
    parser.add_argument("--results", default="nightly-results.json")
    args = parser.parse_args()
    if not args.project:
        sys.exit("--project or SMOKE_PROJECT: the compose project of the running lab")

    with open(os.path.join(QUESTIONS, "index.json")) as f:
        entries = hands_on(json.load(f))
    if args.only:
        wanted = args.only.split(",")
        chosen = [e for e in entries if e[1] in wanted]
        missing = set(wanted) - {e[1] for e in chosen}
        if missing:
            sys.exit(f"no such hands-on scenario: {', '.join(sorted(missing))}")
    else:
        chosen = select(entries, args.seed, args.sample)
    no_solution = 0
    for _, _, directory in chosen:
        with open(os.path.join(directory, "question.md")) as f:
            no_solution += runnable_solution(f.read()) is None

    lab = Lab(args.project)
    deadline = time.monotonic() + args.budget_minutes * 60
    results = []
    for number, (exam, qid, _) in enumerate(chosen, 1):
        if time.monotonic() > deadline:
            break
        result = run_one(lab, exam, qid)
        results.append(result)
        print(f"[{number}/{len(chosen)}] {qid}: {result['outcome']} ({result['seconds']}s)", flush=True)
        if result["outcome"] == "infrastructure":
            break  # nothing after this can run
        with open(args.results, "w") as f:
            json.dump(results, f, indent=1)

    commit = subprocess.run(["git", "-C", REPO, "rev-parse", "--short", "HEAD"], capture_output=True,
                            text=True).stdout.strip()
    meta = {"when": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%d %H:%M UTC"),
            "commit": commit, "seed": args.seed, "selected": len(chosen), "not_run": len(chosen) - len(results),
            "no_solution": no_solution}
    report = render(results, meta)
    with open(args.report, "w") as f:
        f.write(report)
    with open(args.results, "w") as f:
        json.dump(results, f, indent=1)
    if os.environ.get("GITHUB_STEP_SUMMARY"):
        with open(os.environ["GITHUB_STEP_SUMMARY"], "a") as f:
            f.write(report)
    print("\n" + report)
    sys.exit(1 if meta["not_run"] or any(r["outcome"] != "ok" for r in results) else 0)


if __name__ == "__main__":
    main()
