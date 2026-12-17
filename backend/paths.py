"""Where a question's files live: <root>/<exam>/<category>/<id>/

CKA is split further, like its menu: <root>/cka/scenarios/... and <root>/cka/exams/...
The exam comes from index.json, the category from the id ("<category>-<number>-<slug>").
"""
import json
import os
import re

ROOT = "/questions"
QUESTION_ID = re.compile(r"^([a-zA-Z0-9][a-zA-Z0-9_-]*?)-[0-9]+-[a-zA-Z0-9_-]+$")
EXAM = re.compile(r"^[a-z0-9]+$")


def category_dir(exam, category):
    if exam == "cka":
        return os.path.join(exam, "exams" if category.startswith("cka-sim-") else "scenarios", category)
    return os.path.join(exam, category)


def question_file(qid, name, root=ROOT):
    """Path of a file of a question in the index, or None if there is no such file."""
    match = QUESTION_ID.fullmatch(qid)
    if not match:
        return None
    try:
        with open(os.path.join(root, "index.json")) as f:
            index = json.load(f)
    except (OSError, ValueError):
        return None
    exam = next((str(q.get("exam", "")) for q in index if q.get("id") == qid), "")
    if not EXAM.fullmatch(exam):
        return None
    path = os.path.join(root, category_dir(exam, match[1]), qid, name)
    return path if os.path.isfile(path) else None
