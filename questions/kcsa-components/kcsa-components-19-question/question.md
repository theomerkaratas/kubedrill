What is special about members of the group `system:masters`?

- [ ] They can only read cluster state
- [ ] They expire after one hour
- [x] They bypass RBAC and cannot be restricted by removing bindings
- [ ] They exist only on worker nodes

---

Certificates with `O=system:masters` should be kept for break-glass use only.
