What does a Kubernetes controller's reconciliation loop do?

- [x] Repeatedly compares desired state with actual state and acts to close the gap
- [ ] Balances network traffic across the replicas of a Service as the load changes
- [ ] Runs a command once when the object is created and then exits for good
- [ ] Compresses etcd data on the control plane to keep its disk usage low

---

Reconciliation is level-triggered and should be idempotent.
