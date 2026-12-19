"""Which question packs the lab agrees to run."""
import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import content  # noqa: E402

NODE = "kindest/node:v1.35.0"


def pack(**changes):
    manifest = {"contentVersion": "0.13.0", "format": 1,
                "requires": {"lab": "0.13.0", "nodeImages": [NODE]}}
    manifest.update(changes)
    return manifest


class Aliases(unittest.TestCase):
    IDS = ["pods-01-new", "pods-02-other"]

    def problems(self, aliases, ids=IDS):
        return content.alias_problems(pack(aliases=aliases), ids)[1]

    def test_a_rename_resolves(self):
        good, found = content.alias_problems(pack(aliases={"pods-01-old": "pods-01-new"}), self.IDS)
        self.assertEqual(found, [])
        self.assertEqual(content.resolve(good, "pods-01-old"), "pods-01-new")
        self.assertEqual(content.resolve(good, "pods-02-other"), "pods-02-other")

    def test_no_aliases_is_fine(self):
        self.assertEqual(content.alias_problems(pack(), self.IDS), ({}, []))
        self.assertEqual(content.alias_problems(pack(aliases=None), self.IDS), ({}, []))
        self.assertEqual(content.alias_problems(pack(aliases={}), self.IDS), ({}, []))

    def test_what_is_refused(self):
        for aliases, text in [
            ({"pods-01-old": "pods-09-gone"}, "not in index.json"),
            ({"pods-00-a": "pods-00-b", "pods-00-b": "pods-01-new"}, "a chain"),
            ({"pods-00-a": "pods-00-b", "pods-00-b": "pods-00-a"}, "a cycle"),
            ({"pods-00-a": "pods-00-a"}, "points at itself"),
            ({"pods-02-other": "pods-01-new"}, "still in index.json"),
            ({"pods-00-a": 3}, "must map to an id"),
            ({"../x": "pods-01-new"}, "not a valid question id"),
            (["pods-00-a"], "not an object"),
        ]:
            with self.subTest(aliases=aliases):
                self.assertIn(text, "\n".join(self.problems(aliases)))

    def test_without_an_index_only_the_shape_is_checked(self):
        self.assertEqual(self.problems({"pods-00-a": "pods-09-gone"}, ids=None), [])


class Check(unittest.TestCase):
    def refused(self, manifest, lab="0.13.0", node=NODE):
        with self.assertRaises(content.ContentError) as caught:
            content.check(manifest, lab, node)
        return str(caught.exception)

    def test_a_matching_pack(self):
        content.check(pack(), "0.13.0", NODE)

    def test_a_newer_lab_runs_an_older_pack(self):
        content.check(pack(), "0.20.1", NODE)

    def test_a_newer_format_asks_for_a_lab_update(self):
        message = self.refused(pack(format=2))
        self.assertIn("format 2", message)
        self.assertIn("update.sh", message)

    def test_a_format_the_lab_dropped(self):
        with self.assertRaises(content.ContentError) as caught:
            content.check(pack(format=1), "2.0.0", NODE, formats=(2,))
        self.assertIn("no longer runs", str(caught.exception))

    def test_a_lab_that_is_too_old(self):
        self.assertIn("need lab 0.13.0", self.refused(pack(), lab="0.12.9"))

    def test_versions_compare_as_numbers_not_text(self):
        content.check(pack(requires={"lab": "0.9.0"}), "0.10.0", NODE)
        self.assertIn("need lab", self.refused(pack(requires={"lab": "0.10.0"}), lab="0.9.0"))

    def test_another_node_image(self):
        self.assertIn("kindest/node:v1.35.0", self.refused(pack(), node="kindest/node:v1.36.0"))

    def test_nothing_required(self):
        content.check(pack(requires={}), "0.1.0", "anything")

    def test_a_pack_without_a_format_or_a_version(self):
        self.refused({"contentVersion": "0.13.0"})
        self.refused({"format": 1})
        self.refused(pack(format=True))
        self.refused(pack(contentVersion="latest"))


class Load(unittest.TestCase):
    def test_no_manifest(self):
        with tempfile.TemporaryDirectory() as root, self.assertRaises(content.ContentError) as caught:
            content.load(root)
        self.assertIn("no manifest.json", str(caught.exception))

    def test_a_broken_manifest(self):
        with tempfile.TemporaryDirectory() as root:
            Path(root, "manifest.json").write_text("{nope")
            with self.assertRaises(content.ContentError):
                content.load(root)
            Path(root, "manifest.json").write_text("[]")
            with self.assertRaises(content.ContentError):
                content.load(root)

    def test_verify_reads_and_checks(self):
        with tempfile.TemporaryDirectory() as root:
            Path(root, "manifest.json").write_text(json.dumps(pack()))
            self.assertEqual(content.verify(root, "0.13.0", NODE)["contentVersion"], "0.13.0")
            with self.assertRaises(content.ContentError):
                content.verify(root, "0.12.0", NODE)


if __name__ == "__main__":
    unittest.main()
