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
