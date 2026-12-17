Nodes, PersistentVolumes and Namespaces are **not in a Namespace**, so a Role can't grant access to them. You need:

```text
ClusterRole + ClusterRoleBinding     valid in the whole cluster
```
