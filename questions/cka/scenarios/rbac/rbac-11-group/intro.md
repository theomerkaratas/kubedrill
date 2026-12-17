RBAC is always the same sentence:

```text
Role         WHAT may be done
RoleBinding  WHO may do it
```

The WHO can be a user, a ServiceAccount or a **group**. With a group you never touch the binding when someone joins.
