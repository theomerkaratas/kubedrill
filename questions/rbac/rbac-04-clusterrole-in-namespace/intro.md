This combination is useful and often misunderstood:

```text
ClusterRole + ClusterRoleBinding   those permissions, EVERYWHERE
ClusterRole + RoleBinding          those permissions, in THIS Namespace only
```

So a ClusterRole can be a reusable template.
