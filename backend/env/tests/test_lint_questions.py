"""The pack linter flags what would break a released pack."""
import json
import sys
import tempfile
import unittest
from pathlib import Path

backend = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(backend), str(backend / "tools")]
import lint_questions  # noqa: E402

NODE = "kindest/node:v1.35.0"


class Lint(unittest.TestCase):
    def make(self, files, index):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        root = Path(tmp.name)
        (root / "manifest.json").write_text(json.dumps(
            {"contentVersion": "1.0.0", "format": 1, "requires": {"lab": "1.0.0", "nodeImages": [NODE]}}))
        (root / "index.json").write_text(json.dumps(index))
        for name in files:
            (root / name).parent.mkdir(parents=True, exist_ok=True)
            (root / name).write_text("true\n")
        return str(root)

    def problems(self, root):
        return lint_questions.problems(root, lab_version="1.0.0", node_image=NODE)

    def test_a_complete_scenario(self):
        base = "cka/scenarios/etcd/etcd-01-inspect/"
        root = self.make([base + n for n in ("question.md", "check.sh", "setup.sh")],
                         [{"exam": "cka", "id": "etcd-01-inspect", "title": "Etcd: inspect"}])
        self.assertEqual(self.problems(root), [])

    def test_a_missing_check_script(self):
        base = "cka/scenarios/etcd/etcd-01-inspect/"
        root = self.make([base + "question.md", base + "setup.sh"],
                         [{"exam": "cka", "id": "etcd-01-inspect", "title": "Etcd: inspect"}])
        self.assertEqual(len(self.problems(root)), 1)
        self.assertIn("check.sh is missing", self.problems(root)[0])

    def test_a_duplicate_id_and_an_unlisted_question(self):
        base = "cka/scenarios/etcd/etcd-01-inspect/"
        entry = {"exam": "cka", "id": "etcd-01-inspect", "title": "Etcd: inspect"}
        root = self.make([base + n for n in ("question.md", "check.sh", "setup.sh")]
                         + ["cka/scenarios/etcd/etcd-02-x/check.sh"], [entry, entry])
        text = "\n".join(self.problems(root))
        self.assertIn("duplicate id", text)
        self.assertIn("not in index.json", text)

    def test_a_pack_for_another_format(self):
        root = self.make([], [])
        Path(root, "manifest.json").write_text(json.dumps({"contentVersion": "1.0.0", "format": 9}))
        self.assertIn("format 9", self.problems(root)[0])

    def test_aliases_are_checked_against_the_index(self):
        base = "cka/scenarios/etcd/etcd-01-inspect/"
        root = self.make([base + n for n in ("question.md", "check.sh", "setup.sh")],
                         [{"exam": "cka", "id": "etcd-01-inspect", "title": "Etcd: inspect"}])
        manifest = Path(root, "manifest.json")
        good = json.loads(manifest.read_text())
        manifest.write_text(json.dumps({**good, "aliases": {"etcd-01-old": "etcd-01-inspect"}}))
        self.assertEqual(self.problems(root), [])
        for aliases, text in [({"etcd-01-old": "etcd-09-gone"}, "not in index.json"),
                              ({"a-01-x": "b-01-x", "b-01-x": "etcd-01-inspect"}, "a chain"),
                              ({"a-01-x": "b-01-x", "b-01-x": "a-01-x"}, "a cycle")]:
            manifest.write_text(json.dumps({**good, "aliases": aliases}))
            self.assertIn(text, "\n".join(self.problems(root)))


if __name__ == "__main__":
    unittest.main()
