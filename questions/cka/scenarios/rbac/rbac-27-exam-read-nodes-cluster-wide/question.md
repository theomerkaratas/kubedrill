# Read nodes cluster-wide

ServiceAccount `inventory` in Namespace `rx-mon` needs to `get` and `list` Nodes. Create ClusterRole `rx-node-reader` and ClusterRoleBinding `rx-node-reader` for it.

<details>
<summary>Hint</summary>

Nodes are not namespaced, so a RoleBinding won't do.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create clusterrole rx-node-reader --verb=get,list --resource=nodes
kubectl create clusterrolebinding rx-node-reader --clusterrole=rx-node-reader --serviceaccount=rx-mon:inventory
```

</details>
