A ServiceAccount may create RoleBindings and has the `bind` verb on all ClusterRoles. What is the threat?

- [x] It can grant itself any permission in that scope
- [ ] It can reboot nodes over SSH, since the bindings include the access to the hosts
- [ ] It can only read the Pods of its own Namespace, and no other kind of object
- [ ] There is none, because a ServiceAccount cannot change the objects of RBAC

---

`bind` bypasses the check that you must already hold the permissions you grant.
