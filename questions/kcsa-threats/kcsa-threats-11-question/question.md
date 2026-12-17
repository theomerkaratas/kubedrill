A ServiceAccount may create RoleBindings and has the `bind` verb on all ClusterRoles. What is the threat?

- [x] It can grant itself any permission in that scope
- [ ] It can reboot nodes over SSH
- [ ] It can only read Pods
- [ ] There is none

---

`bind` bypasses the check that you must already hold the permissions you grant.
