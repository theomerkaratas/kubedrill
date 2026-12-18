Which component decides on which node a new Pod will run?

- [ ] kubelet
- [x] kube-scheduler
- [ ] kube-controller-manager
- [ ] kube-proxy

---

The scheduler watches for Pods without a node, filters and scores nodes, and binds the Pod to the best one. The kubelet then starts it.
