"""python3 -m unittest discover -s backend/env/tests"""
import json
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from paths import question_file  # noqa: E402

ROOT = Path(__file__).resolve().parents[3] / "questions"
INDEX = json.loads((ROOT / "index.json").read_text())


class Paths(unittest.TestCase):
    def test_every_indexed_question_resolves(self):
        for q in INDEX:
            names = ["question.md"] if q.get("type") == "quiz" else ["question.md", "setup.sh", "check.sh"]
            for name in names:
                self.assertIsNotNone(question_file(q["id"], name, str(ROOT)), f'{q["id"]}/{name}')

    def test_every_question_folder_is_indexed_once_under_its_exam(self):
        on_disk = sorted((p.parent.relative_to(ROOT).parts[0], p.parent.name)
                         for p in ROOT.rglob("question.md"))
        self.assertEqual(on_disk, sorted((q["exam"], q["id"]) for q in INDEX))

    def test_cka_is_split_into_scenarios_and_exams(self):
        self.assertEqual(sorted(p.name for p in (ROOT / "cka").iterdir() if p.is_dir()), ["exams", "scenarios"])
        self.assertTrue(all(p.name.startswith("cka-sim-") for p in (ROOT / "cka" / "exams").iterdir() if p.is_dir()))
        self.assertFalse(any(p.name.startswith("cka-sim-") for p in (ROOT / "cka" / "scenarios").iterdir()))

    def test_unknown_or_unsafe_ids(self):
        for qid in ["nope-01-missing", "../etc", "helm-01-../../x", ""]:
            self.assertIsNone(question_file(qid, "setup.sh", str(ROOT)))


if __name__ == "__main__":
    unittest.main()
