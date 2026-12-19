"""Which scenarios need the worker node, so that the single-node lab (LAB_NODES=1) can say so.

    python3 backend/tools/needs_worker.py            # list them, with the share that works unchanged
    python3 backend/tools/needs_worker.py --write    # put "needs": ["worker"] into questions/index.json
    python3 backend/tools/needs_worker.py --check    # exit 1 if index.json is out of date (lint_questions.py does this)

The rule: a scenario needs the worker if its question.md, setup.sh or check.sh uses $WORKER or
cka-worker, cordons or drains, taints a node, joins a machine (kubeadm join, new_node, start_machine),
or if it is in EXTRA: scenarios which name no node but only make sense with two (one Pod per node).
"index.json" carries the result as an optional field on the entry, which labs of format 1 ignore.
"""
import json
import os
import re
import sys

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
sys.path.insert(0, os.path.join(REPO, "backend"))
from paths import QUESTION_ID, category_dir  # noqa: E402

QUESTIONS = os.path.join(REPO, "questions")
INDEX = os.path.join(QUESTIONS, "index.json")

RULES = (
    r"\$\{?WORKER\b|cka-worker",
    r"\b(cordon|uncordon|drain)\b",
    r"kubectl\s+taint|\btaint\s+node",
    r"kubeadm\s+(join|token)|\bnew_node\b|\bstart_machine\b|\bremove_extra_nodes\b",
)

# Needs two nodes without saying so: a Pod per node, spreading, a toleration for a taint that
# a single kind node does not have.
EXTRA = {
    "cka-sim-a-12-one-per-node", "cka-sim-b-12-one-per-node", "cka-sim-c-12-one-per-node",
    "cka-sim-j-12-without-the-scheduler", "hardtasks-12-one-replica-per-node",
    "scheduling-09-spread", "scheduling-11-anti-affinity", "scheduling-38-spread-nodes",
    "scheduling-31-exam-run-on-the-control-plane", "scheduling-37-toleration-for-cp",
}


def text_of(folder):
    out = ""
    for name in ("question.md", "setup.sh", "check.sh"):
        path = os.path.join(QUESTIONS, folder, name)
        if os.path.exists(path):
            with open(path, errors="ignore") as f:
                out += "\n" + f.read()
    return out


def needs_worker(entry):
    qid = entry["id"]
    if entry.get("type") == "quiz" or qid in EXTRA:
        return qid in EXTRA
    match = QUESTION_ID.fullmatch(qid)
    if not match:
        return False
    text = text_of(category_dir(entry["exam"], match[1]) + "/" + qid)
    return any(re.search(rule, text, re.M) for rule in RULES)


def load():
    with open(INDEX) as f:
        raw = f.read()
    return raw, json.loads(raw)


def dump(index):
    return "[\n" + ",\n".join("  " + json.dumps(e, ensure_ascii=False) for e in index) + "\n]\n"


def wanted(index):
    """The index with "needs" as it should be."""
    out = []
    for e in index:
        e = {k: v for k, v in e.items() if k != "needs"}
        if needs_worker(e):
            e["needs"] = ["worker"]
        out.append(e)
    return out


def stale(raw=None, index=None):
    """The ids whose "needs" is not what the rule says."""
    if index is None:
        _, index = load()
    return [a["id"] for a, b in zip(index, wanted(index)) if a.get("needs") != b.get("needs")]


def main(argv):
    raw, index = load()
    if dump(index) != raw:
        sys.exit("index.json is not in the layout this tool writes (one entry per line)")
    new = wanted(index)
    hands_on = [e for e in new if e.get("type") != "quiz"]
    n = sum(1 for e in hands_on if "needs" in e)
    print(f"{len(hands_on)} scenarios, {n} need the worker, {len(hands_on) - n} "
          f"({100 * (len(hands_on) - n) / len(hands_on):.1f}%) work on one node")
    if "--write" in argv:
        with open(INDEX, "w") as f:
            f.write(dump(new))
    elif "--check" in argv and stale(index=index):
        print("index.json is out of date: run python3 backend/tools/needs_worker.py --write")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
