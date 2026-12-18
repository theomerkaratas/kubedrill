What is true about the data in a Kubernetes Secret by default?

- [x] It is only base64-encoded unless encryption at rest is configured
- [ ] It is always encrypted with AES in etcd by the API server, by default
- [ ] It is hashed with SHA-256 before it is stored in etcd, so it can't be read
- [ ] It is stored on the kubelet of each node only, and never in etcd

---

Restrict access with RBAC and enable encryption at rest for etcd.
