"""python3 -m unittest discover -s backend/env/tests"""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "checker"))
from clusters import classify, group, memory_bytes  # noqa: E402


def container(cid, labels=None, entrypoint=None):
    return {"Id": cid, "Config": {"Labels": labels, "Entrypoint": entrypoint}}


def lab(cid, project):
    return container(cid, {"com.docker.compose.project": project, "com.docker.compose.service": "env"},
                     ["bash", "/lab/entrypoint.sh"])


class Clusters(unittest.TestCase):
    def test_kind_nodes_are_one_cluster(self):
        nodes = [container(i, {"io.x-k8s.kind.cluster": "dev"}) for i in ("a", "b")]
        self.assertEqual(group(nodes, None), [{"id": "kind:dev", "type": "kind", "name": "dev",
                                              "containers": ["a", "b"], "current": False}])

    def test_k3d_and_minikube(self):
        self.assertEqual(classify(container("a", {"k3d.cluster": "x"})), ("k3d", "x"))
        self.assertEqual(classify(container("a", {"name.minikube.sigs.k8s.io": "mk"})), ("minikube", "mk"))

    def test_kubedrill_lab(self):
        self.assertEqual(classify(lab("a", "kubedrill")), ("kubedrill", "kubedrill"))

    def test_the_apps_own_lab_is_marked_and_listed_first(self):
        found = group([lab("a", "another"), lab("b", "mine")], "mine")
        self.assertEqual([(c["name"], c["current"]) for c in found], [("mine", True), ("another", False)])

    def test_other_containers_are_invisible(self):
        self.assertIsNone(classify(container("a", None)))
        self.assertIsNone(classify(container("a", {"com.docker.compose.project": "shop",
                                                   "com.docker.compose.service": "db"})))
        self.assertIsNone(classify(container("a", {"com.docker.compose.project": "shop",
                                                   "com.docker.compose.service": "env"}, ["npm", "start"])))

    def test_memory(self):
        self.assertEqual(memory_bytes("657.5MiB / 7.75GiB"), int(657.5 * 1024**2))
        self.assertEqual(memory_bytes("1.5GiB / 7.75GiB"), int(1.5 * 1024**3))
        self.assertEqual(memory_bytes(""), 0)


if __name__ == "__main__":
    unittest.main()
