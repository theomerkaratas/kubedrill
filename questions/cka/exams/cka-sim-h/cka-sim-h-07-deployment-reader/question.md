# A ServiceAccount that may read Deployments

1. Create ServiceAccount `release-viewer` in Namespace `h-release`
2. Create ClusterRole `h-release-viewer` which allows to `get` Deployments
3. Bind the two with ClusterRoleBinding `h-release-viewer-binding`

<details>
<summary>Hint</summary>

Deployments are in the `apps` API group. `kubectl create clusterrole` fills that in for you.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n h-release create serviceaccount release-viewer
kubectl create clusterrole h-release-viewer --verb=get --resource=deployments
kubectl create clusterrolebinding h-release-viewer-binding --clusterrole=h-release-viewer --serviceaccount=h-release:release-viewer
```

</details>
