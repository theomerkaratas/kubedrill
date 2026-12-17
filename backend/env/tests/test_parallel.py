"""Which setups may run at the same time."""
import sys
import unittest
from pathlib import Path

root = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(root / "backend" / "env"))
from parallel import parallel_safe  # noqa: E402

HEAD = "source /questions/_shared/exam.sh\nfresh_ns demo\n"


class ParallelSafe(unittest.TestCase):
    def test_a_namespace_with_objects_in_it(self):
        self.assertTrue(parallel_safe(HEAD + "kubectl -n demo create deployment web --image=nginx\n"))

    def test_manifests_and_course_files(self):
        self.assertTrue(parallel_safe(HEAD + "kubectl apply -f - <<'YAML'\nkind: Pod\nYAML\n"
                                      "fresh_dir /course/x\nput /course/x/a <<'EOF'\na; b && c\nEOF\n"))

    def test_commands_on_a_node(self):
        self.assertFalse(parallel_safe(HEAD + "on \"$WORKER\" 'systemctl stop kubelet'\n"))
        self.assertFalse(parallel_safe(HEAD + "node_sh <<'EOF'\nls\nEOF\n"))

    def test_changes_to_nodes(self):
        for command in ["kubectl cordon cka-worker", "kubectl taint node cka-worker a=b:NoExecute",
                        "kubectl label node cka-worker disk=ssd"]:
            self.assertFalse(parallel_safe(HEAD + command), command)

    def test_cluster_wide_objects(self):
        for kind in ["CustomResourceDefinition", "ValidatingWebhookConfiguration", "Node"]:
            self.assertFalse(parallel_safe(HEAD + f"kubectl apply -f - <<'YAML'\nkind: {kind}\nYAML\n"), kind)
        self.assertFalse(parallel_safe(HEAD + "kubectl -n kube-system delete pod x"))

    def test_anything_unfamiliar(self):
        for script in [HEAD + "gateway_crds", HEAD + "sleep 5", HEAD + "for i in 1 2; do\nkubectl get ns\ndone",
                       HEAD + "kubectl get ns; reboot", "source /questions/_shared/nodes.sh\nfresh_ns a", ""]:
            self.assertFalse(parallel_safe(script), script)

    def test_exam_8(self):
        setups = sorted((root / "questions/cka/exams/cka-sim-h").glob("*/setup.sh"))
        unsafe = {int(p.parent.name.split("-")[3]) for p in setups if not parallel_safe(p.read_text())}
        self.assertEqual(len(setups), 17)
        self.assertTrue({3, 6, 9} <= unsafe)
        self.assertLessEqual(len(unsafe), 5)


if __name__ == "__main__":
    unittest.main()
