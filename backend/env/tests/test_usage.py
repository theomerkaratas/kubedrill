"""The usage report adds up the lab's containers."""
import json
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from usage import memory_bytes, summarize  # noqa: E402


def row(cpu, mem):
    return json.dumps({"CPUPerc": cpu, "MemUsage": f"{mem} / 7.75GiB", "ID": "x"})


class Usage(unittest.TestCase):
    def test_sums_the_containers(self):
        out = "\n".join([row("12.5%", "657.5MiB"), row("1.0%", "1.5GiB")])
        self.assertEqual(summarize(out), {"cpu": 0.1, "memory": int(657.5 * 1024**2) + int(1.5 * 1024**3)})

    def test_cores_not_percent(self):
        self.assertEqual(summarize(row("250.0%", "10MiB"))["cpu"], 2.5)

    def test_nothing_running_is_none(self):
        self.assertIsNone(summarize(""))
        self.assertIsNone(summarize("Error response from daemon: boom"))

    def test_odd_lines_are_skipped(self):
        self.assertEqual(summarize("warning\n" + row("100%", "1MiB"))["cpu"], 1.0)
        self.assertIsNone(summarize('{"ID": "x"}'))

    def test_memory(self):
        self.assertEqual(memory_bytes("657.5MiB / 7.75GiB"), int(657.5 * 1024**2))
        self.assertEqual(memory_bytes("1.5GiB / 7.75GiB"), int(1.5 * 1024**3))
        self.assertEqual(memory_bytes(""), 0)


if __name__ == "__main__":
    unittest.main()
