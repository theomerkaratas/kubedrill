"""An exam shares one cluster, so no question may break its control plane."""
import re
import unittest
from pathlib import Path

exams = Path(__file__).resolve().parents[3] / "questions" / "cka" / "exams"
COMPONENT = r"kube-(apiserver|controller-manager|scheduler)\.yaml|manifests/(etcd|kube-)"


class ExamIsolation(unittest.TestCase):
    def test_setups_break_control_planes_only_on_their_own_machines(self):
        for path in exams.glob("*/*/setup.sh"):
            script = path.read_text()
            if not re.search(COMPONENT, script):
                continue
            with self.subTest(question=path.parent.name):
                self.assertRegex(script, r"new_(node|cluster)")
                self.assertNotRegex(script, r"on \"?\$\{?CONTROLPLANE|node_sh")

    def test_tasks_that_touch_a_control_plane_component_say_where_to_ssh(self):
        for path in exams.glob("*/*/question.md"):
            text = path.read_text()
            if re.search(r"kube-(controller-manager|scheduler)\.yaml|[Ss]top the `kube-scheduler`", text):
                with self.subTest(question=path.parent.name):
                    self.assertIn("ssh kube-", text)


if __name__ == "__main__":
    unittest.main()
