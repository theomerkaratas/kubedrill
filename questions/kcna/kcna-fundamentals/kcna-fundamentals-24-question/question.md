What does `kubectl drain <node>` do?

- [x] Marks the node unschedulable and evicts its Pods so they run elsewhere
- [ ] Deletes the node object and the machine
- [ ] Only stops new Pods from being scheduled
- [ ] Restarts the kubelet

---

Drain includes cordon. DaemonSet Pods are skipped with --ignore-daemonsets.
