# One ConfigMap only

User `ops-ece` may `get` and `update` ConfigMap `feature-flags` in `rbac-44`, and no other ConfigMap. Create Role and RoleBinding `flags`.

<details>
<summary>Hint</summary>

`kubectl create role --resource-name=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rbac-44 create role flags --verb=get,update --resource=configmaps --resource-name=feature-flags
kubectl -n rbac-44 create rolebinding flags --role=flags --user=ops-ece
```

</details>
