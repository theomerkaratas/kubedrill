"""The parallel safe audit reduces a cluster to a snapshot, diffs two, and tells how leaving a scenario ended."""
import json
import sys
import unittest
from pathlib import Path

backend = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(backend), str(backend / "tools")]
import audit_parallel_safe as audit  # noqa: E402


def listing(*items):
    return json.dumps({"kind": "List", "items": list(items)})


def obj(kind, name, namespace=None, **extra):
    meta = {"name": name, "uid": name + "-uid", "resourceVersion": "7", "creationTimestamp": "t"}
    if namespace:
        meta["namespace"] = namespace
    return {"kind": kind, "apiVersion": "v1", "metadata": meta, **extra}


class FakeCluster:
    """What the control plane answers: the lists of a cluster that is changed by the test."""

    def __init__(self):
        self.cluster_scoped = [obj("Namespace", "default"), obj("Namespace", "kube-system"),
                               obj("Node", "cka-worker", spec={}), obj("StorageClass", "standard")]
        self.namespaced = [obj("ConfigMap", "coredns", "kube-system", data={"Corefile": "x"})]
        self.pods = [obj("Pod", "coredns-abc", "kube-system")]
        self.files = "aaa" * 21 + "a" + "  /etc/kubernetes/manifests/etcd.yaml"
        self.helm = ""
        self.fail = set()

    def __call__(self, cmd):
        args = cmd[2:] if cmd[0] == "kubectl" else cmd
        if cmd[0] == "sh":
            return 0, self.helm if "helm" in cmd[2] else self.files
        if args[0] == "api-resources":
            if "--namespaced=false" in args:
                return 0, "namespaces\nnodes\nstorageclasses\n"
            return 0, "configmaps\nevents\npods\nsecrets\n"
        if args[0] == "get" and args[1] == "pods":
            return 0, listing(*self.pods)
        if args[0] == "get" and "-A" in args:
            return 0, listing(*self.namespaced)
        if args[0] == "get":
            return 0, listing(*self.cluster_scoped)
        return 1, "?"


class Snapshots(unittest.TestCase):
    def test_what_the_api_sets_by_itself_is_not_compared(self):
        a = audit.snapshot(FakeCluster())
        c = FakeCluster()
        for item in c.cluster_scoped + c.namespaced:
            item["metadata"]["resourceVersion"] = "999"
            item["metadata"]["uid"] = "other"
            item["status"] = {"phase": "Active"}
        self.assertEqual(audit.diff(a, audit.snapshot(c)), [])

    def test_a_new_namespace_a_changed_object_and_a_removed_one_are_found(self):
        a = audit.snapshot(FakeCluster())
        c = FakeCluster()
        c.cluster_scoped.append(obj("Namespace", "demo"))
        c.namespaced[0]["data"] = {"Corefile": "changed"}
        c.cluster_scoped = [i for i in c.cluster_scoped if i["metadata"]["name"] != "standard"]
        self.assertEqual(set(audit.diff(a, audit.snapshot(c))), {
            "changed namespaced/ConfigMap/kube-system/coredns", "added cluster/Namespace/demo",
            "removed cluster/StorageClass/standard"})

    def test_nodes_are_compared_by_labels_taints_and_cordon(self):
        a = audit.snapshot(FakeCluster())
        c = FakeCluster()
        node = c.cluster_scoped[2]
        node["metadata"]["annotations"] = {"node.alpha.kubernetes.io/ttl": "0"}  # changes by itself
        self.assertEqual(audit.diff(a, audit.snapshot(c)), [])
        node["spec"] = {"taints": [{"key": "kubedrill.io/x", "effect": "NoSchedule"}]}
        self.assertEqual(audit.diff(a, audit.snapshot(c)), ["changed cluster/Node/cka-worker"])
        node["spec"] = {"unschedulable": True}
        self.assertEqual(audit.diff(a, audit.snapshot(c)), ["changed cluster/Node/cka-worker"])

    def test_secrets_are_compared_by_name_not_by_data(self):
        c = FakeCluster()
        c.namespaced.append(obj("Secret", "token", "kube-system", type="x", data={"t": "1"}))
        a = audit.snapshot(c)
        c.namespaced[1]["data"] = {"t": "2"}
        self.assertEqual(audit.diff(a, audit.snapshot(c)), [])

    def test_only_the_namespaces_the_cluster_had_are_looked_into(self):
        a = audit.snapshot(FakeCluster())
        c = FakeCluster()
        c.namespaced.append(obj("ConfigMap", "mine", "demo"))  # in a namespace that does not exist in the baseline
        self.assertEqual(audit.diff(a, audit.snapshot(c)), [])
        c.namespaced.append(obj("ConfigMap", "mine", "kube-system"))
        self.assertEqual(audit.diff(a, audit.snapshot(c)), ["added namespaced/ConfigMap/kube-system/mine"])

    def test_what_is_in_a_new_namespace_is_not_looked_into_but_the_namespace_is(self):
        base = audit.snapshot(FakeCluster())
        c = FakeCluster()
        c.cluster_scoped.append(obj("Namespace", "demo"))
        c.namespaced.append(obj("ConfigMap", "kube-root-ca.crt", "demo"))
        # Taken the way the audit takes the later one: with the namespaces of the baseline.
        after = audit.snapshot(c, audit.namespaces_of(base))
        self.assertEqual(audit.diff(base, after), ["added cluster/Namespace/demo"])

    def test_pods_of_the_system_namespaces_are_not_compared_but_others_are(self):
        a = audit.snapshot(FakeCluster())
        c = FakeCluster()
        c.pods = [obj("Pod", "coredns-xyz", "kube-system")]
        self.assertEqual(audit.diff(a, audit.snapshot(c)), [])
        c.pods.append(obj("Pod", "web-1", "default"))
        self.assertEqual(audit.diff(a, audit.snapshot(c)), ["added pod/default/web-1"])

    def test_files_manifests_and_helm_releases(self):
        a = audit.snapshot(FakeCluster())
        c = FakeCluster()
        c.files += "\n/course/1\n/var/lib/kubedrill/footprint/x-1-y"
        c.helm = "web\n"
        self.assertEqual(audit.diff(a, audit.snapshot(c)), [
            "added file//course/1", "added file//var/lib/kubedrill/footprint/x-1-y", "added helm/web"])
        c = FakeCluster()
        c.files = "bbb" * 21 + "b" + "  /etc/kubernetes/manifests/etcd.yaml"  # a control plane manifest was edited
        self.assertEqual(audit.diff(a, audit.snapshot(c)), ["changed file//etc/kubernetes/manifests/etcd.yaml"])

    def test_a_part_that_cannot_be_read_is_not_an_empty_part(self):
        class Broken(FakeCluster):
            def __call__(self, cmd):
                if cmd[0] == "kubectl" and "api-resources" in cmd and "--namespaced=false" in cmd:
                    return 1, "connection refused"
                return super().__call__(cmd)

        a = audit.snapshot(FakeCluster())
        diff = audit.diff(a, audit.snapshot(Broken()))
        self.assertIn("added error/cluster-kinds", diff)
        self.assertIn("removed cluster/Namespace/default", diff)


class Noise(unittest.TestCase):
    def test_what_changes_by_itself_is_left_out_of_a_diff(self):
        c = FakeCluster()
        a = audit.snapshot(c)
        c.namespaced[0]["data"] = {"Corefile": "rewritten"}
        b = audit.snapshot(c)
        noise = audit.noise_between(a, b)
        self.assertEqual(noise, {"namespaced/ConfigMap/kube-system/coredns"})
        c.cluster_scoped.append(obj("Namespace", "demo"))
        self.assertEqual(audit.diff(b, audit.snapshot(c), noise), ["added cluster/Namespace/demo"])


class Leaving(unittest.TestCase):
    def log(self, *texts):
        return [{"at": i, "text": t} for i, t in enumerate(texts)]

    def test_only_what_came_after_the_marker_counts(self):
        log = self.log(audit.CLEANED, "Setup finished", "Removing what the scenario you left created")
        # The marker is the last step before leaving, and an earlier cleanup is not this one.
        texts = audit.after_marker(log, (1, "Setup finished"))
        self.assertEqual(texts, ["Removing what the scenario you left created"])
        self.assertEqual(audit.cleanup_outcome(texts), "pending")

    def test_the_outcomes(self):
        self.assertEqual(audit.cleanup_outcome(["Removing what the scenario you left created", audit.CLEANED]), "kept")
        self.assertEqual(audit.cleanup_outcome(["Could not remove everything a-1-x created: boom"]), "failed")
        self.assertEqual(audit.cleanup_outcome(["Deleting the environment of the scenario you left"]), "replaced")
        self.assertEqual(audit.cleanup_outcome([]), "pending")

    def test_a_marker_that_is_gone_means_the_whole_log(self):
        self.assertEqual(audit.after_marker(self.log("a", "b"), (99, "gone")), ["a", "b"])


class Reporting(unittest.TestCase):
    def test_the_report_names_what_was_left(self):
        results = [{"id": "a-1-x", "outcome": "ok", "detail": "", "differences": []},
                   {"id": "b-1-y", "outcome": "left-difference", "detail": "setup made: added cluster/Namespace/demo",
                    "differences": ["added cluster/StorageClass/sc"], "seconds": 3}]
        meta = {"when": "now", "commit": "abc", "with_setup": 10, "classified_safe": 4, "not_run": 0}
        report = audit.render(results, meta)
        self.assertIn("| left-difference | 1 |", report)
        self.assertIn("b-1-y", report)
        self.assertIn("added cluster/StorageClass/sc", report)

    def test_a_clean_run_says_so(self):
        meta = {"when": "now", "commit": "abc", "with_setup": 10, "classified_safe": 4, "not_run": 0}
        report = audit.render([{"id": "a-1-x", "outcome": "ok", "detail": "", "differences": []}], meta)
        self.assertIn("left the cluster as it found it", report)


class Choosing(unittest.TestCase):
    classes = [{"id": f"s-{i:02d}-x", "exam": "cka", "safe": True, "reason": ""} for i in range(10)] + [
        {"id": "u-01-x", "exam": "cka", "safe": False, "reason": "node"},
        {"id": "k-01-x", "exam": "ckad", "safe": True, "reason": ""}]

    def test_only_safe_ones_are_sampled_and_the_sample_is_stable(self):
        a = audit.choose(self.classes, None, None, 4, "seed")
        self.assertEqual(a, audit.choose(self.classes, None, None, 4, "seed"))
        self.assertEqual(len(a), 4)
        self.assertTrue(all(c["safe"] for c in a))

    def test_all_of_them_and_by_exam(self):
        self.assertEqual(len(audit.choose(self.classes, None, None, 0, "x")), 11)
        self.assertEqual([c["id"] for c in audit.choose(self.classes, None, ["ckad"], 0, "x")], ["k-01-x"])

    def test_an_unsafe_or_unknown_id_is_refused(self):
        for only in ("u-01-x", "nope"):
            with self.assertRaises(SystemExit):
                audit.choose(self.classes, only, None, 0, "x")


if __name__ == "__main__":
    unittest.main()
