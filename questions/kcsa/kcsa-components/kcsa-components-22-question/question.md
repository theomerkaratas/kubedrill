What can someone do with read access to an etcd backup file from a default cluster?

- [ ] Only read events, which do not contain the Secrets of the cluster
- [ ] Nothing without kubectl, as the file is encrypted with the key of the cluster
- [ ] Only list the names of the Namespaces, since the file keeps no object data
- [x] Read every object, including Secret values

---

Backups need the same protection as etcd itself.
