# Take permissions away

An audit found that ServiceAccount `bot` in Namespace `rb07` can do **anything in the whole cluster**. It only needs to list Pods in `rb07`.

1. Find the binding responsible and delete it
2. Give it a Role and RoleBinding `minimal` for exactly what it needs

<details>
<summary>Hint 1</summary>

`kubectl get clusterrolebindings -o wide | grep bot`

</details>

<details>
<summary>Hint 2</summary>

Delete that ClusterRoleBinding, then create the narrow Role.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get clusterrolebindings -o wide | grep bot
kubectl delete clusterrolebinding kubedrill-temp-admin
kubectl -n rb07 create role minimal --verb=list --resource=pods
kubectl -n rb07 create rolebinding minimal --role=minimal --serviceaccount=rb07:bot
```

Adding the narrow Role alone would have changed nothing, because the cluster-admin binding would still be there.

</details>
