A Service has no endpoints. What is the first thing to check?

- [ ] Whether etcd is healthy on every one of the control plane nodes
- [ ] Whether the Namespace has a ResourceQuota that has been used up
- [ ] Whether the node that runs the Pod has a taint that repels it
- [x] Whether its selector matches the labels of running, ready Pods

---

`kubectl get endpointslices` or `kubectl get endpoints` shows what the Service selects.
