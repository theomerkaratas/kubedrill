What does `kubectl cordon <node>` do?

- [ ] Evicts all the Pods from the node and marks it unschedulable
- [ ] Shuts the node down once it has evicted all of its Pods
- [ ] Removes the node from the cluster and deletes the Pods that ran on it
- [x] Marks the node unschedulable and leaves its running Pods alone

---

Use `kubectl uncordon` to make it schedulable again.
