view, edit and admin already exist. A RoleBinding limits them to one Namespace.

```text
kubectl create rolebinding B --clusterrole=view --user=NAME -n NS
```
