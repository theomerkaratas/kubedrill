What does a taint on a node do?

- [ ] Attracts all the Pods of the cluster to the tainted node
- [ ] Marks the node as having a failed kubelet
- [ ] Encrypts the disk of the node so Pods cannot read it
- [x] Repels Pods that do not have a matching toleration

---

A taint has a key, value and effect: NoSchedule, PreferNoSchedule or NoExecute.
