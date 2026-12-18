What does the Kubernetes network model require of Pod networking?

- [ ] Pods can only talk to each other through Services, never by IP
- [x] Every Pod can reach every other Pod using its IP address, without NAT
- [ ] Each node has to be on a separate subnet and must use NAT between nodes
- [ ] Pods share a single IP address per node and are told apart by their ports

---

A CNI plugin implements this model.
