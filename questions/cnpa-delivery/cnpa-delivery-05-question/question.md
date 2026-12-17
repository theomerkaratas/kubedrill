What is the usual GitOps way to roll back a bad release?

- [ ] Run kubectl edit in production
- [ ] Restore etcd from a snapshot
- [x] Revert the commit that introduced it
- [ ] Recreate the cluster

---

Git history is the record of desired state, so reverting it rolls back.
