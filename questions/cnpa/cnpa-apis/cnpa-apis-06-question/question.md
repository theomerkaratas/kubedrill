Why should a reconcile function be idempotent?

- [ ] It prevents the use of CRDs
- [ ] Kubernetes calls it exactly once
- [ ] It disables leader election
- [x] It may run many times for the same object and must reach the same result

---

Controllers are retried after errors, restarts and resyncs.
