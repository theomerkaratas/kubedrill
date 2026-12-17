RBAC is always the same sentence:

```text
Role         WHAT may be done
RoleBinding  WHO may do it
```

Reading Pods and running commands **inside** them are different permissions. `exec` is a subresource: `pods/exec`, with verb `create`.
