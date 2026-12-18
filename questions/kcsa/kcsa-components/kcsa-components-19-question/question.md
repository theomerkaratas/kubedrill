What is special about members of the group `system:masters`?

- [ ] They can only read the state of the cluster, and cannot change any of its objects
- [ ] They expire after one hour, and a new certificate must be requested then
- [x] They bypass RBAC and cannot be restricted by removing bindings
- [ ] They exist only on worker nodes, where the kubelet uses them to join the cluster

---

Certificates with `O=system:masters` should be kept for break-glass use only.
