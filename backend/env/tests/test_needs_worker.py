"""needs_worker.py: which scenarios need the worker, and that index.json says so."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "..", "tools"))
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", ".."))
import needs_worker  # noqa: E402


class NeedsWorker(unittest.TestCase):
    def test_index_is_up_to_date(self):
        self.assertEqual(needs_worker.stale(), [], "run python3 backend/tools/needs_worker.py --write")

    def test_the_rule(self):
        _, index = needs_worker.load()
        needs = {e["id"] for e in index if "needs" in e}
        self.assertIn("scheduling-11-anti-affinity", needs)  # in EXTRA
        self.assertIn("cka-sim-a-08-join-node", needs)  # kubeadm join
        self.assertNotIn(index[0]["id"], needs)  # a plain Service task

    def test_most_scenarios_work_on_one_node(self):
        _, index = needs_worker.load()
        hands_on = [e for e in index if e.get("type") != "quiz"]
        share = sum(1 for e in hands_on if "needs" not in e) / len(hands_on)
        self.assertGreater(share, 0.7)

    def test_the_field_is_the_only_change(self):
        raw, index = needs_worker.load()
        self.assertEqual(needs_worker.dump(index), raw)
        for e in index:
            self.assertIn(e.get("needs"), (None, ["worker"]))


if __name__ == "__main__":
    unittest.main()
