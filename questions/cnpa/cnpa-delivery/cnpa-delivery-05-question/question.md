What is the usual GitOps way to roll back a bad release?

- [ ] Run kubectl edit in production, and put the old values back by hand
- [ ] Restore etcd from a snapshot that was taken before the release
- [x] Revert the commit that introduced it
- [ ] Recreate the cluster from the repository, with the previous release in it

---

Git history is the record of desired state, so reverting it rolls back.
