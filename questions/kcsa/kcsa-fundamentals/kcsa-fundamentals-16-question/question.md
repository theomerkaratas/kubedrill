How is a NetworkPolicy enforced?

- [ ] By etcd, which applies the rules when the objects are written to it
- [x] By the CNI plugin, if it supports NetworkPolicy
- [ ] By the scheduler, which only places Pods on nodes that the policy allows
- [ ] By CoreDNS, which only answers the names of the Services that are allowed

---

The API accepts the object either way. Without a supporting CNI it does nothing.
