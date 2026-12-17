# A cluster-wide reader

User `capacity-bot` must be able to `get` and `list` Nodes. Create ClusterRole and ClusterRoleBinding `rbac-39-nodes`.

<details>
<summary>Hint</summary>

`kubectl create clusterrole` and `clusterrolebinding`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create clusterrole rbac-39-nodes --verb=get,list --resource=nodes
kubectl create clusterrolebinding rbac-39-nodes --clusterrole=rbac-39-nodes --user=capacity-bot
```

</details>
