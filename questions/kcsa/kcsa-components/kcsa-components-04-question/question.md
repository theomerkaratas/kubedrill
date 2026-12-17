What is the risk of the kubelet read-only port 10255?

- [ ] It allows writing to etcd
- [x] It exposes Pod and node information without authentication
- [ ] It rotates certificates too often
- [ ] It disables the scheduler

---

It should stay disabled (port 0).
