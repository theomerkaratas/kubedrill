What is a typical first step of lateral movement after a Pod is compromised?

- [x] Using its mounted ServiceAccount token to query the API
- [ ] Upgrading the kubelet on the node to a version that has a known flaw in it
- [ ] Rotating the cluster CA, so that the other Pods lose their connection
- [ ] Adding a NetworkPolicy, which limits the traffic that the Pod receives

---

This is why unneeded tokens should not be mounted.
