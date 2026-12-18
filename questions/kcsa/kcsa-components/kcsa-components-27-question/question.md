What does --audit-log-path on the API server do?

- [ ] Sets the path of the etcd backup
- [ ] Writes container logs to the node
- [ ] Rotates the API server certificate
- [x] Enables audit logging to the given file, according to the audit policy

---

Without an audit policy file nothing meaningful is recorded. Audit logs answer who did what, and when.
