What does `kubectl cordon <node>` do?

- [ ] Evicts all Pods from the node
- [ ] Shuts the node down
- [ ] Removes the node from the cluster
- [x] Marks the node unschedulable without touching the Pods already running on it

---

Use `kubectl uncordon` to make it schedulable again.
