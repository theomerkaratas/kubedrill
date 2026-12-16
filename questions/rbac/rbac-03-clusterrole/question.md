# Permissions for cluster-wide things

ServiceAccount `bot` in Namespace `rb03` collects inventory. Allow it to `get` and `list` **nodes**, with a ClusterRole and ClusterRoleBinding both called `kubedrill-node-reader`.

<details>
<summary>Hint 1</summary>

`kubectl create clusterrole --help`

</details>

<details>
<summary>Hint 2</summary>

The ServiceAccount is still given as `--serviceaccount=rb03:bot`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create clusterrole kubedrill-node-reader --verb=get,list --resource=nodes
kubectl create clusterrolebinding kubedrill-node-reader --clusterrole=kubedrill-node-reader --serviceaccount=rb03:bot
```

The ServiceAccount lives in one Namespace, but what it is allowed to do can be cluster-wide.

</details>
