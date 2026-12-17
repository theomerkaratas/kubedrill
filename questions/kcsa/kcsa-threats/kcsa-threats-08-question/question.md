What does allowPrivilegeEscalation: false prevent?

- [ ] Editing RBAC objects
- [ ] Scheduling on control plane nodes
- [ ] Mounting ConfigMaps
- [x] A process gaining more privileges than its parent, for example through setuid binaries

---

It sets no_new_privs on the container process.
