What is the difference between a RoleBinding and a ClusterRoleBinding that both reference the same ClusterRole?

- [ ] The RoleBinding grants more permissions, because it is checked before other bindings
- [ ] A RoleBinding cannot reference a ClusterRole, only a Role of its own Namespace
- [ ] There is no difference, as both bindings give the same access in all Namespaces
- [x] The RoleBinding grants the permissions only in its Namespace

---

Binding a ClusterRole with a RoleBinding is the usual way to reuse one definition per Namespace.
