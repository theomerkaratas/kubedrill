Why should a reconcile function be idempotent?

- [ ] It prevents the use of CRDs, which need a function that has side effects
- [ ] Kubernetes calls it exactly once per object, so it must be safe to repeat
- [ ] It disables leader election, so that all replicas can run it in parallel
- [x] It may run many times for the same object and must reach the same result

---

Controllers are retried after errors, restarts and resyncs.
