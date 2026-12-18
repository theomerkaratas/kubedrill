A Service has no endpoints. What is the first thing to check?

- [ ] Whether etcd is healthy
- [ ] Whether the Namespace has a quota
- [ ] Whether the node has a taint
- [x] Whether its selector matches the labels of running, ready Pods

---

`kubectl get endpointslices` or `kubectl get endpoints` shows what the Service selects.
