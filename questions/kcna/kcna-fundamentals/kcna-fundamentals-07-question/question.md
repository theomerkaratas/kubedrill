Which component is the only one that reads from and writes to etcd?

- [ ] kube-scheduler
- [x] kube-apiserver
- [ ] kubelet
- [ ] kube-controller-manager

---

All other components, and kubectl, go through the API server. It is the front door of the control plane.
