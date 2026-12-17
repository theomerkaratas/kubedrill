How is a NetworkPolicy enforced?

- [ ] By etcd
- [x] By the CNI plugin, if it supports NetworkPolicy
- [ ] By the scheduler
- [ ] By CoreDNS

---

The API accepts the object either way. Without a supporting CNI it does nothing.
