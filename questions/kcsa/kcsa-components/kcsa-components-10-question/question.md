Which statement about Pod networking is true by default?

- [x] Any Pod can reach any other Pod in the cluster
- [ ] Pods in different Namespaces are isolated from each other at the network level
- [ ] All Pod traffic is encrypted between the nodes by the CNI plugin of the cluster
- [ ] Egress to the internet is always blocked, unless a NetworkPolicy allows it

---

Isolation requires NetworkPolicies and a CNI plugin that enforces them.
