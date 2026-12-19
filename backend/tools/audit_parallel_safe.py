"""Audits the "parallel safe" classification against a real cluster:  bash backend/tools/audit_parallel_safe.sh

For each scenario the classifier calls safe (Env.SetupParallelSafe), against a running lab, it

 1. takes a snapshot of the cluster (the baseline),
 2. runs the setup, through env:8000 like the page does,
 3. leaves the scenario, which makes env keep the cluster and remove what the setup created, in the
    background (the fast path of internal/env/lifecycle.go), and waits for that to end,
 4. takes a snapshot again and diffs it against the baseline.

Every scenario that leaves a difference is reported, with the difference. So is a safe scenario whose
cluster was replaced after all or whose cleanup failed: the fast path was not what it was meant to be.

A snapshot is: namespaces; every cluster-scoped kind (nodes with their labels, taints and
unschedulable, CRDs, webhooks, APIServices, StorageClasses, PriorityClasses, ClusterRoles, ...); what is in
the namespaces the cluster started with (kube-system included), apart from pods, events and the like that
change by themselves; the static pod manifests; Helm releases; and /course and /var/lib/kubedrill on the
control plane. Two snapshots of the idle cluster are taken first, and whatever differs between them (it
changes by itself) is left out of every diff.

The list of safe scenarios comes from the Go classifier itself (a test behind the build tag audit).
It never changes a scenario. The lab is the compose project in $SMOKE_PROJECT (see audit_parallel_safe.sh).
"""
import argparse
import datetime
import hashlib
import json
import os
import random
import signal
import subprocess
import sys
import time

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
sys.path.insert(0, os.path.join(REPO, "backend"))
sys.path.insert(0, os.path.dirname(__file__))
import nightly_scenarios as nightly  # noqa: E402  (the lab's HTTP client)

LEASE = "audit"
SETUP_TIMEOUT = nightly.SETUP_TIMEOUT
CLEANUP_TIMEOUT = 600  # env gives up on a cleanup after 5 minutes
CLEANED = "Removed what the scenario you left created"  # CleanedStep in internal/env/lifecycle.go
CLEANING = "Removing what the scenario you left created"
CLEAN_FAILED = "Could not remove everything"
REPLACING = "Deleting the environment of the scenario you left"
NOISE_WAIT = 20  # seconds between the two snapshots of the idle cluster

CONTROL_PLANE = "cka-control-plane"
KUBECTL = ["kubectl", "--kubeconfig=/etc/kubernetes/admin.conf"]
# Namespaced kinds that change by themselves, or whose contents are not what is looked at.
SKIP_KINDS = {"events", "endpoints", "endpointslices", "leases", "controllerrevisions", "pods",
              "podmetrics", "nodemetrics", "csistoragecapacities"}
# Objects in these are pods that restart and are replaced under new names, which is not a difference.
SYSTEM_NAMESPACES = ("kube-system", "kube-public", "kube-node-lease", "local-path-storage")
VOLATILE_METADATA = ("resourceVersion", "uid", "creationTimestamp", "generation", "managedFields", "selfLink",
                     "ownerReferences", "deletionTimestamp", "deletionGracePeriodSeconds")


# ---- snapshots ----------------------------------------------------------------------------------

def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, default=str).encode()).hexdigest()[:12]


def reduce_object(item):
    """(key, what is compared) for an object of `kubectl get -o json`. Status and what the API sets by itself are
    left out, secrets are reduced to their names and types (their data rotates), the rest is compared whole."""
    kind = item.get("kind", "?")
    meta = item.get("metadata", {})
    name = meta.get("name", "?")
    namespace = meta.get("namespace")
    key = f"{kind}/{namespace}/{name}" if namespace else f"{kind}/{name}"
    if kind == "Node":
        spec = item.get("spec", {})
        return key, {"labels": meta.get("labels", {}), "taints": spec.get("taints", []),
                     "unschedulable": bool(spec.get("unschedulable"))}
    if kind == "Secret":
        return key, {"type": item.get("type"), "labels": meta.get("labels", {})}
    body = {k: v for k, v in item.items() if k not in ("status", "apiVersion", "kind")}
    body["metadata"] = {k: v for k, v in meta.items() if k not in VOLATILE_METADATA}
    return key, {"hash": digest(body)}


def reduce_items(listing, keep=lambda item: True):
    out = {}
    for item in listing.get("items", []):
        if keep(item):
            key, value = reduce_object(item)
            out[key] = value
    return out


def parse_listing(text):
    """The JSON of a `kubectl get`. Empty output is an empty list; so is an error that left nothing readable."""
    text = text.strip()
    if not text:
        return {"items": []}
    try:
        data = json.loads(text)
    except ValueError:
        return {"items": []}
    if data.get("kind") != "List":  # a single object
        return {"items": [data]}
    return data


def snapshot(cluster, namespaces=None):
    """A dict of "section/key" -> comparable value. `cluster` runs a command on the control plane and returns
    (exit code, output). A part that could not be read is recorded as a key of its own ("error/..."), so that it
    is not mistaken for a part that is empty. namespaces are those whose contents are looked into: the ones the
    cluster started with (the baseline's); by default those it has now."""
    snap = {}

    def kubectl(*args):
        return cluster(KUBECTL + list(args))

    def objects(kinds, *flags):
        code, out = kubectl("get", ",".join(kinds), "-o", "json", "--show-managed-fields=false", "--ignore-not-found", *flags)
        # A kind whose API does not answer fails the command but not the others: what was read is kept.
        return code, parse_listing(out), out

    code, out = kubectl("api-resources", "--namespaced=false", "--verbs=list", "-o", "name")
    kinds = out.split()
    if code or not kinds:
        snap["error/cluster-kinds"] = {"output": out[-200:]}
    else:
        code, listing, out = objects(kinds)
        if code and not listing["items"]:
            snap["error/cluster-scoped"] = {"output": out[-200:]}
        for key, value in reduce_items(listing).items():
            snap["cluster/" + key] = value
        started = namespaces if namespaces is not None else {
            i["metadata"]["name"] for i in listing["items"] if i.get("kind") == "Namespace"}

        code, out = kubectl("api-resources", "--namespaced=true", "--verbs=list", "-o", "name")
        kinds = [k for k in out.split() if k.split(".")[0] not in SKIP_KINDS]
        if code or not kinds:
            snap["error/namespaced-kinds"] = {"output": out[-200:]}
        else:
            code, listing, out = objects(kinds, "-A")
            if code and not listing["items"]:
                snap["error/namespaced"] = {"output": out[-200:]}
            # What is in the namespaces the cluster had before: what is in the namespaces of scenarios is seen as the
            # namespace itself, which is in the part above.
            for key, value in reduce_items(listing, lambda i: i["metadata"].get("namespace") in started).items():
                snap["namespaced/" + key] = value
            # Pods by name, outside the system namespaces, where the cluster replaces them under new names.
            code, out = kubectl("get", "pods", "-A", "-o", "json", "--show-managed-fields=false")
            for item in parse_listing(out)["items"]:
                meta = item["metadata"]
                if meta.get("namespace") not in SYSTEM_NAMESPACES:
                    snap[f"pod/{meta['namespace']}/{meta['name']}"] = {}

    # Files: the static pod manifests (they are the control plane), /course, and the lists env keeps (the
    # directory they are in is made by the first and stays, so only files are looked at).
    code, out = cluster(["sh", "-c", "sha256sum /etc/kubernetes/manifests/*.yaml 2>&1; "
                                      "find /course -mindepth 1 2>/dev/null | sort; "
                                      "find /var/lib/kubedrill -mindepth 1 -type f 2>/dev/null | sort"])
    for line in out.splitlines():
        line = line.strip()
        if not line:
            continue
        parts = line.split(None, 1)
        path = parts[1] if len(parts) == 2 and len(parts[0]) == 64 else line
        snap["file/" + path] = {"line": line}
    code, out = cluster(["sh", "-c", "KUBECONFIG=/etc/kubernetes/admin.conf helm list -A -q 2>&1"])
    for line in out.splitlines():
        if line.strip():
            snap["helm/" + line.strip()] = {}
    return snap


def namespaces_of(snap):
    """The namespaces a snapshot has."""
    prefix = "cluster/Namespace/"
    return {k[len(prefix):] for k in snap if k.startswith(prefix)}


def diff(before, after, noise=frozenset()):
    """The differences between two snapshots, as lines "added ...", "removed ...", "changed ...", minus the keys
    in noise."""
    lines = []
    for key in sorted(set(before) | set(after)):
        if key in noise:
            continue
        if key not in before:
            lines.append(f"added {key}")
        elif key not in after:
            lines.append(f"removed {key}")
        elif before[key] != after[key]:
            lines.append(f"changed {key}")
    return lines


def noise_between(a, b):
    """The keys that differ between two snapshots of the cluster left alone: those change by themselves."""
    return frozenset(line.split(" ", 1)[1] for line in diff(a, b))


# ---- what happened since the scenario was left ---------------------------------------------------

def after_marker(log, marker):
    """The texts of the status log after the entry `marker` (a (at, text) pair, or None for all)."""
    texts = [(e["at"], e["text"]) for e in log]
    if marker in texts:
        texts = texts[len(texts) - texts[::-1].index(marker):]
    return [t for _, t in texts]


def cleanup_outcome(texts):
    """What leaving the scenario came to, from the texts logged since: "kept" (the cluster stayed and was
    cleaned), "failed" (the cleanup did not remove everything, so the cluster is replaced), "replaced" (the cluster
    was deleted, the old path), "pending" (not decided yet)."""
    if any(t.startswith(CLEAN_FAILED) for t in texts):
        return "failed"
    if any(t == CLEANED for t in texts):
        return "kept"
    if any(t.startswith(REPLACING) for t in texts):
        return "replaced"
    return "pending"


# ---- driving the lab -------------------------------------------------------------------------------

class Audit(nightly.Lab):
    def cluster(self, args, timeout=120):
        cmd = ["docker", "compose", "-p", self.project, "-f", os.path.join(REPO, "docker-compose.yml"), "exec", "-T",
               "env", "docker", "exec", "-i", CONTROL_PLANE] + args
        try:
            done = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout, stdin=subprocess.DEVNULL)
        except subprocess.TimeoutExpired:
            return 124, "timed out"
        return done.returncode, done.stdout + (done.stderr if done.returncode else "")

    def lease(self):
        self.request(f"http://env:8000/api/env/lease/{LEASE}", post=True, timeout=20)

    def wait_ready(self, seconds=nightly.READY_TIMEOUT):
        deadline = time.monotonic() + seconds
        reset = False
        while time.monotonic() < deadline:
            self.lease()
            state = (self.status() or {}).get("state")
            if state == "ready":
                return True
            if state == "error" and not reset:
                reset = True
                self.request("http://env:8000/api/env/reset", post=True, timeout=20)
            time.sleep(3)
        return False

    def last_step(self):
        log = (self.status() or {}).get("log") or []
        return (log[-1]["at"], log[-1]["text"]) if log else None

    def leave(self):
        self.request(f"http://env:8000/api/env/release/{LEASE}?discard=1&now=1", post=True, timeout=20)

    def wait_cleanup(self, marker, seconds=CLEANUP_TIMEOUT):
        """What leaving came to, and the log since. Waits for the cleanup to end, or the cluster to be replaced."""
        deadline = time.monotonic() + seconds
        texts = []
        while time.monotonic() < deadline:
            texts = after_marker((self.status() or {}).get("log") or [], marker)
            outcome = cleanup_outcome(texts)
            if outcome != "pending":
                return outcome, texts
            time.sleep(1)
        return "timeout", texts

    def stable_snapshot(self):
        """A snapshot of the idle cluster and the keys that change by themselves."""
        first = snapshot(self.cluster)
        time.sleep(NOISE_WAIT)
        self.lease()
        second = snapshot(self.cluster)
        return second, noise_between(first, second)


def audit_one(lab, qid, base, noise):
    """(result, base, noise). base and noise are None afterwards when the cluster was replaced."""
    began = time.monotonic()
    result = {"id": qid, "outcome": "ok", "detail": "", "differences": []}

    def done(outcome, detail="", differences=()):
        result.update(outcome=outcome, detail=detail, differences=list(differences),
                      seconds=round(time.monotonic() - began))
        return result

    if not lab.wait_ready():
        return done("infrastructure", "the environment was not ready after 15 minutes"), None, None
    if base is None:
        base, noise = lab.stable_snapshot()
    body, err = lab.request(f"http://env:8000/api/env/prepare/{qid}", post=True, timeout=SETUP_TIMEOUT)
    if body is None:
        return done("infrastructure", f"prepare: {err}"), None, None
    if not body.get("ok"):
        # A failed setup makes env replace the cluster when it is left, which is the old path: not an audit of the fast one.
        marker = lab.last_step()
        lab.leave()
        lab.wait_cleanup(marker)
        return done("setup-error", body.get("output", "")[-1500:]), None, None
    traces = diff(base, snapshot(lab.cluster, namespaces_of(base)), noise)

    marker = lab.last_step()
    lab.leave()
    outcome, texts = lab.wait_cleanup(marker)
    lab.lease()  # keep the cluster awake: the idle period starts when the cleanup ends
    detail = "\n".join(texts[-6:])
    if outcome == "failed":
        return done("cleanup-failed", detail), None, None
    if outcome == "replaced":
        return done("not-kept", "the cluster was replaced although the scenario is classified safe:\n" + detail), None, None
    if outcome == "timeout":
        return done("cleanup-timeout", detail), None, None
    left = diff(base, snapshot(lab.cluster, namespaces_of(base)), noise)
    if left:
        # Something is left on the cluster: the audit leaves it to the next scenario's baseline no more.
        return done("left-difference", "\n".join(f"setup made: {t}" for t in traces[:6]), left), None, None
    if not traces:
        result["note"] = "the setup left no trace in the snapshot, so the audit could not tell"
    return done("ok"), base, noise


# ---- reporting -------------------------------------------------------------------------------------

ORDER = ["left-difference", "cleanup-failed", "not-kept", "cleanup-timeout", "setup-error", "infrastructure", "ok"]
TITLE = "Parallel safe audit"


def render(results, meta):
    counts = {}
    for r in results:
        counts[r["outcome"]] = counts.get(r["outcome"], 0) + 1
    blind = [r["id"] for r in results if r.get("note")]
    lines = [f"## {TITLE}", "",
             f"{meta['when']}, commit `{meta['commit']}`. {meta['classified_safe']} of {meta['with_setup']} scenarios with a "
             f"setup are classified safe; {len(results)} audited"
             + (f", {meta['not_run']} not run." if meta["not_run"] else "."), ""]
    lines += ["| outcome | scenarios |", "| --- | ---: |"]
    lines += [f"| {o} | {counts[o]} |" for o in ORDER if o in counts]
    if blind:
        lines += ["", f"{len(blind)} setups left no trace in the snapshot (the audit can't tell for these): "
                      + ", ".join(f"`{b}`" for b in blind[:20]) + (" ..." if len(blind) > 20 else "")]
    bad = [r for r in results if r["outcome"] != "ok"]
    if not bad:
        lines += ["", "Every audited scenario left the cluster as it found it."]
    for r in sorted(bad, key=lambda r: (ORDER.index(r["outcome"]), r["id"])):
        lines += ["", f"<details><summary><code>{r['id']}</code>: {r['outcome']}</summary>", "", "```"]
        lines += r["differences"] or []
        if r["detail"]:
            lines += ["", r["detail"].strip()[-1200:]]
        lines += ["```", "", "</details>"]
    return "\n".join(lines) + "\n"


def classified(path):
    with open(path) as f:
        return json.load(f)


def classify():
    """The classifier's answer for every scenario with a setup, from the Go test behind the build tag audit."""
    out = os.path.join(os.environ.get("TMPDIR", "/tmp"), f"kubedrill-audit-classes-{os.getpid()}.json")
    env = dict(os.environ, KUBEDRILL_AUDIT_OUT=out)
    done = subprocess.run(["go", "test", "-tags", "audit", "-run", "TestAuditClassification", "-count=1", "./internal/env/"],
                          cwd=os.path.join(REPO, "backend"), env=env, capture_output=True, text=True)
    if done.returncode:
        sys.exit("the classifier could not be run:\n" + done.stdout + done.stderr)
    try:
        return classified(out)
    finally:
        os.remove(out)


def choose(classes, only, exam, sample, seed):
    safe = [c for c in classes if c["safe"] and (not exam or c["exam"] in exam)]
    if only:
        wanted = only.split(",")
        known = {c["id"]: c for c in classes}
        unknown = [w for w in wanted if w not in known]
        if unknown:
            sys.exit(f"no such scenario with a setup: {', '.join(unknown)}")
        unsafe = [w for w in wanted if not known[w]["safe"]]
        if unsafe:
            sys.exit(f"not classified safe, so not audited: {', '.join(unsafe)}")
        return [known[w] for w in wanted]
    # In an order that depends on the seed alone, so that a run that is cut short by its budget has still audited a
    # sample of every kind of scenario, and the same seed audits the same ones.
    safe.sort(key=lambda c: c["id"])
    random.Random(seed).shuffle(safe)
    return safe[:sample] if sample else safe


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--project", default=os.environ.get("SMOKE_PROJECT", ""))
    parser.add_argument("--seed", default=datetime.date.today().isoformat())
    parser.add_argument("--sample", type=int, default=30, help="how many safe scenarios (0: all of them)")
    parser.add_argument("--exam", help="comma-separated exams to take scenarios from (default: all)")
    parser.add_argument("--only", help="comma-separated ids to audit instead of a sample")
    parser.add_argument("--budget-minutes", type=int, default=240)
    parser.add_argument("--report", default="audit-report.md")
    parser.add_argument("--results", default="audit-results.json")
    args = parser.parse_args()
    if not args.project:
        sys.exit("--project or SMOKE_PROJECT: the compose project of the running lab")

    classes = classify()
    chosen = choose(classes, args.only, args.exam.split(",") if args.exam else None, args.sample, args.seed)
    lab = Audit(args.project)
    deadline = time.monotonic() + args.budget_minutes * 60
    results, base, noise = [], None, None
    # Stopping it (Ctrl-C, or SIGTERM from a CI job that ran out of time) still reports what was audited.
    signal.signal(signal.SIGTERM, lambda *_: (_ for _ in ()).throw(KeyboardInterrupt()))
    try:
        for number, c in enumerate(chosen, 1):
            if time.monotonic() > deadline:
                break
            result, base, noise = audit_one(lab, c["id"], base, noise)
            results.append(result)
            print(f"[{number}/{len(chosen)}] {c['id']}: {result['outcome']} ({result['seconds']}s)"
                  + "".join(f"\n    {d}" for d in result["differences"][:8]), flush=True)
            with open(args.results, "w") as f:
                json.dump(results, f, indent=1)
            if result["outcome"] == "infrastructure":
                break
    except KeyboardInterrupt:
        print("\nStopped: reporting what was audited", flush=True)

    commit = subprocess.run(["git", "-C", REPO, "rev-parse", "--short", "HEAD"], capture_output=True,
                            text=True).stdout.strip()
    meta = {"when": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%d %H:%M UTC"), "commit": commit,
            "with_setup": len(classes), "classified_safe": sum(c["safe"] for c in classes),
            "not_run": len(chosen) - len(results)}
    report = render(results, meta)
    with open(args.report, "w") as f:
        f.write(report)
    print("\n" + report)
    sys.exit(1 if meta["not_run"] or any(r["outcome"] != "ok" for r in results) else 0)


if __name__ == "__main__":
    main()
