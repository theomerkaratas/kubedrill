What is the risk of the kubelet read-only port 10255?

- [ ] It allows writing to etcd from any machine that can reach the port of the node
- [x] It exposes Pod and node information without authentication
- [ ] It rotates the certificates of the kubelet too often, which makes clients fail
- [ ] It disables the scheduler on the node, so that no new Pods can be started there

---

It should stay disabled (port 0).
