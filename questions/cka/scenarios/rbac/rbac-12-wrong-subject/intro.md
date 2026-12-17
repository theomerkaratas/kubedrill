RBAC is always the same sentence:

```text
Role         WHAT may be done
RoleBinding  WHO may do it
```

A RoleBinding to a ServiceAccount that does not exist is accepted without complaint. It just grants nothing.
