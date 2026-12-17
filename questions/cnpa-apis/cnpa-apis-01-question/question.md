What does a Kubernetes controller's reconciliation loop do?

- [x] Repeatedly compares desired state with actual state and acts to close the gap
- [ ] Balances network traffic
- [ ] Runs a command once and exits
- [ ] Compresses etcd data

---

Reconciliation is level-triggered and should be idempotent.
