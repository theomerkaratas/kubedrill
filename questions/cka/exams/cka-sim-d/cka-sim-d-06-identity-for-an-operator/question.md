# ClusterRole, ServiceAccount and Deployment

A monitoring tool has to see Deployments in **every** Namespace, read-only.

1. Create ServiceAccount `watcher` in Namespace `d-observe`
2. Create ClusterRole `d-deployment-viewer` allowing `get`, `list`, `watch` on Deployments
3. Grant it to the ServiceAccount cluster-wide with a binding named `d-deployment-viewer`
4. Run Deployment `watcher` (`nginx:1.27-alpine`, 1 replica) in `d-observe` as that ServiceAccount

<details>
<summary>Hint</summary>

A RoleBinding would only cover one Namespace.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n d-observe create serviceaccount watcher
kubectl create clusterrole d-deployment-viewer --verb=get,list,watch --resource=deployments.apps
kubectl create clusterrolebinding d-deployment-viewer --clusterrole=d-deployment-viewer --serviceaccount=d-observe:watcher
kubectl -n d-observe create deployment watcher --image=nginx:1.27-alpine --dry-run=client -o yaml \
  | sed 's|    spec:|    spec:\n      serviceAccountName: watcher|' | kubectl apply -f -
kubectl -n d-observe rollout status deployment watcher --timeout=120s
```

</details>
