What does `kubectl drain <node>` do?

- [x] Marks the node unschedulable and evicts its Pods so they run elsewhere
- [ ] Deletes the node object from the API and shuts the machine down for good
- [ ] Only stops new Pods from being scheduled, and keeps the rest running
- [ ] Restarts the kubelet and the container runtime on that node

---

Drain includes cordon. DaemonSet Pods are skipped with --ignore-daemonsets.
