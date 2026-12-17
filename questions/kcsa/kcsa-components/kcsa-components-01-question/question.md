Which component is the only one that should talk to etcd directly in a standard cluster?

- [ ] kube-scheduler
- [x] kube-apiserver
- [ ] kube-proxy
- [ ] kubelet

---

All other components go through the API server.
