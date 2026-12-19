"""Checks the questions pack before it is released:  python3 backend/tools/lint_questions.py

 - manifest.json fits the lab of this checkout (format, version, node image)
 - the aliases of renamed questions point at questions that exist, with no chains or cycles
 - every index entry has its files, ids are unique, and no question is missing from the index
 - every script parses
"""
import json
import os
import re
import subprocess
import sys

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
sys.path.insert(0, os.path.join(REPO, "backend"))
sys.path.insert(0, os.path.dirname(__file__))
import content  # noqa: E402
import needs_worker  # noqa: E402
from paths import QUESTION_ID, category_dir  # noqa: E402

QUESTIONS = os.path.join(REPO, "questions")
HANDS_ON = ("question.md", "check.sh", "setup.sh")


def problems(root=QUESTIONS, lab_version=None, node_image=None):
    found = []
    if lab_version is None:
        lab_version = open(os.path.join(REPO, "VERSION")).read().strip()
    if node_image is None:
        match = re.search(r"NODE_IMAGE=(\S+)", open(os.path.join(REPO, "backend/env/Dockerfile")).read())
        node_image = match[1] if match else ""
    try:
        content.check(content.load(root), lab_version, node_image)  # aliases are checked below, all of them
    except content.ContentError as exc:
        found.append(f"manifest.json: {exc}")

    with open(os.path.join(root, "index.json")) as f:
        index = json.load(f)
    try:
        manifest = content.load(root)
    except content.ContentError:
        manifest = {}  # reported above
    # Every problem of the alias map, not just the first one verify() raised.
    found += [f"manifest.json: {line}" for line in content.alias_problems(
        manifest, [q.get("id") for q in index if isinstance(q, dict)])[1]]
    if root == QUESTIONS:
        found += [f"{qid}: \"needs\" in index.json does not match the scripts, run backend/tools/needs_worker.py --write"
                  for qid in needs_worker.stale(index=index)]
    seen = set()
    expected = set()
    for q in index:
        qid = q.get("id")
        if not qid or not q.get("exam") or not q.get("title"):
            found.append(f"index.json: an entry without id, exam or title: {q}")
            continue
        if qid in seen:
            found.append(f"index.json: duplicate id {qid}")
        seen.add(qid)
        match = QUESTION_ID.fullmatch(qid)
        if not match:
            found.append(f"{qid}: not a valid question id")
            continue
        folder = os.path.join(category_dir(q["exam"], match[1]), qid)
        if q.get("type") == "quiz":
            # Multiple choice: in the exam's quiz.json, or a folder of its own with a question.md.
            if not (os.path.isfile(os.path.join(root, q["exam"], "quiz.json"))
                    or os.path.isfile(os.path.join(root, folder, "question.md"))):
                found.append(f"{qid}: neither {q['exam']}/quiz.json nor {folder}/question.md exists")
            continue
        expected.add(folder)
        for name in HANDS_ON:
            if not os.path.isfile(os.path.join(root, folder, name)):
                found.append(f"{qid}: {folder}/{name} is missing")

    for exam in sorted(d for d in os.listdir(root) if os.path.isdir(os.path.join(root, d)) and d != "_shared"):
        for base, dirs, files in os.walk(os.path.join(root, exam)):
            if "check.sh" in files or "setup.sh" in files:
                folder = os.path.relpath(base, root)
                if folder not in expected:
                    found.append(f"{folder}: has scripts but is not in index.json")
                dirs[:] = []
    return found


def syntax_errors(root=QUESTIONS):
    scripts = []
    for base, _, files in os.walk(root):
        scripts += [os.path.join(base, f) for f in files if f.endswith(".sh")]
    found = []
    for i in range(0, len(scripts), 200):
        for script in scripts[i:i + 200]:
            result = subprocess.run(["bash", "-n", script], capture_output=True, text=True)
            if result.returncode:
                found.append(f"{os.path.relpath(script, root)}: {result.stderr.strip()}")
    return found


if __name__ == "__main__":
    errors = problems() + syntax_errors()
    for line in errors[:100]:
        print(f"error: {line}")
    if len(errors) > 100:
        print(f"... and {len(errors) - 100} more")
    print(f"{len(errors)} problem(s)" if errors else "questions: ok")
    sys.exit(1 if errors else 0)
