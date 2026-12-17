# One ConfigMap only

ServiceAccount `toggler` in Namespace `rx-flags` may `get` and `update` the ConfigMap `feature-flags` and **no other** ConfigMap. Create Role `toggler` and RoleBinding `toggler`.

<details>
<summary>Hint</summary>

`--resource-name`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rx-flags create role toggler --verb=get,update --resource=configmaps --resource-name=feature-flags
kubectl -n rx-flags create rolebinding toggler --role=toggler --serviceaccount=rx-flags:toggler
```

</details>
