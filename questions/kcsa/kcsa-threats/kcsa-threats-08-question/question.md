What does allowPrivilegeEscalation: false prevent?

- [ ] Editing RBAC objects, such as Roles and bindings, from inside of the container
- [ ] Scheduling on control plane nodes, which have a taint that most Pods lack
- [ ] Mounting ConfigMaps into the container as files with the rights of the owner
- [x] A process gaining more privileges than its parent, for example through setuid binaries

---

It sets no_new_privs on the container process.
