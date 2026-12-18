What does the Kubernetes network model require of Pod networking?

- [ ] Pods can only talk through Services
- [x] Every Pod can reach every other Pod using its IP address, without NAT
- [ ] Each node has to be on a separate subnet and use NAT
- [ ] Pods share one IP address per node

---

A CNI plugin implements this model.
