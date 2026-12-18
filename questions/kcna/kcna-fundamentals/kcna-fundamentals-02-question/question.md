Which control plane component stores the state of the whole cluster?

- [ ] kube-scheduler
- [ ] kubelet
- [x] etcd
- [ ] kube-proxy

---

etcd is a consistent key-value store that holds all cluster data. Only the API server talks to it directly.
