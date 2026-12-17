# Access to custom resources

ServiceAccount `operator` in Namespace `kx-ops` must be able to `get`, `list` and `watch` the custom resources `sprinklers` (group `lab.kubedrill.io`) in that Namespace. Create a Role and RoleBinding named `sprinkler-reader`.

<details>
<summary>Hint</summary>

`--resource=sprinklers.lab.kubedrill.io`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kx-ops create role sprinkler-reader --verb=get,list,watch --resource=sprinklers.lab.kubedrill.io
kubectl -n kx-ops create rolebinding sprinkler-reader --role=sprinkler-reader --serviceaccount=kx-ops:operator
```

</details>
