What does --audit-log-path on the API server do?

- [ ] Sets the path of the etcd backup that the API server writes every hour
- [ ] Writes the logs of the containers to the node, in the given directory
- [ ] Rotates the certificate of the API server and stores the old one in the file
- [x] Enables audit logging to the given file, according to the audit policy

---

Without an audit policy file nothing meaningful is recorded. Audit logs answer who did what, and when.
