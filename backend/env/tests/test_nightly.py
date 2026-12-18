"""The nightly scenario check picks its sample, tells runnable solutions from prose, and reports."""
import sys
import unittest
from pathlib import Path

backend = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(backend), str(backend / "tools")]
import nightly_scenarios as nightly  # noqa: E402


def md(body, summary="Show solution"):
    return f"# Task\n\ntext\n\n<details>\n<summary>{summary}</summary>\n\n{body}\n\n</details>\n"


class Solutions(unittest.TestCase):
    def test_a_plain_bash_block_is_runnable(self):
        self.assertIn("kubectl get pods", nightly.runnable_solution(md("```bash\nkubectl get pods\n```")))

    def test_hints_are_not_solutions(self):
        self.assertIsNone(nightly.runnable_solution(md("```bash\nkubectl get pods\n```", "Hint 1")))

    def test_no_solution_at_all(self):
        self.assertIsNone(nightly.runnable_solution("# Task\n\nDo it.\n"))

    def test_editors_and_placeholders_need_a_person(self):
        for body in ("vim /etc/foo", "kubectl edit deploy web", "kubectl exec -it pod -- sh",
                     "kubectl get pod <pod-name>", "echo ...", "less /var/log/x"):
            self.assertIsNone(nightly.runnable_solution(md(f"```bash\n{body}\n```")), body)

    def test_non_shell_blocks_are_not_a_script(self):
        self.assertIsNone(nightly.runnable_solution(md("```yaml\na: b\n```\n```bash\nkubectl apply -f x\n```")))


class Sample(unittest.TestCase):
    entries = ([("cka", f"cka-{n:02d}", f"/q/cka/scenarios/c/cka-{n:02d}") for n in range(100)]
               + [("cka", "cka-sim-01-x", "/q/cka/exams/cka-sim-01/cka-sim-01-x")]
               + [("ckad", f"ckad-{n}", f"/q/ckad/c/ckad-{n}") for n in range(3)]
               + [("lfcs", "lfcs-1", "/q/lfcs/c/lfcs-1"), ("sc104", "sc104-1", "/q/sc104/c/sc104-1"),
                  ("kcna", "kcna-1", "/q/kcna/c/kcna-1")])

    def test_sample_size_and_exams(self):
        chosen = nightly.select(self.entries, "a", 40)
        self.assertEqual(sum(e[0] == "cka" for e in chosen), 40)
        self.assertEqual({e[0] for e in chosen}, {"cka", "ckad", "lfcs", "sc104"})
        self.assertEqual(sum(e[0] == "ckad" for e in chosen), 3)

    def test_mock_exams_are_not_sampled(self):
        for seed in "abcdefgh":
            self.assertNotIn("cka-sim-01-x", [e[1] for e in nightly.select(self.entries, seed, 200)])

    def test_same_seed_same_sample_other_seed_other_sample(self):
        self.assertEqual(nightly.select(self.entries, "a"), nightly.select(self.entries, "a"))
        self.assertNotEqual(nightly.select(self.entries, "a"), nightly.select(self.entries, "b"))


class Report(unittest.TestCase):
    meta = {"when": "now", "commit": "abc", "seed": "s", "selected": 3, "not_run": 0, "no_solution": 2}

    def test_failures_are_listed(self):
        results = [{"id": "a-01-x", "exam": "cka", "outcome": "ok", "detail": ""},
                   {"id": "b-01-y", "exam": "cka", "outcome": "setup-error", "detail": "boom"}]
        text = nightly.render(results, self.meta)
        self.assertIn("2 scenarios run, 1 failed", text)
        self.assertIn("b-01-y", text)
        self.assertIn("boom", text)
        self.assertNotIn("a-01-x", text)
        self.assertIn("2 of 3", text)

    def test_clean_run_has_no_failure_section(self):
        text = nightly.render([{"id": "a-01-x", "exam": "cka", "outcome": "ok", "detail": ""}], self.meta)
        self.assertIn("0 failed", text)
        self.assertNotIn("Failures", text)


if __name__ == "__main__":
    unittest.main()
