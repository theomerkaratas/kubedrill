What is the difference between a Role and a ClusterRole?

- [ ] A Role is meant for human users, and a ClusterRole is meant for Pods
- [x] A Role grants permissions in one namespace, a ClusterRole cluster-wide
- [ ] A Role can only read objects, while a ClusterRole can read and also write them
- [ ] There is no difference at all, except for the name and the API group of the object

---

A ClusterRole can also be bound inside a single namespace with a RoleBinding.
