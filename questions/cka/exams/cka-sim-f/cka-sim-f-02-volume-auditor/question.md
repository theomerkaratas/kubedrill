# A Pod that may list PersistentVolumes

In Namespace `f-audit`:

1. Create ServiceAccount `volume-auditor`
2. Allow it to `list` all PersistentVolumes in the cluster, with ClusterRole `f-volume-auditor` and ClusterRoleBinding `f-volume-auditor-binding`
3. Create Pod `volume-auditor` with image `redis:7-alpine`, running as that ServiceAccount

<details>
<summary>Hint</summary>

PersistentVolumes are not namespaced, so a RoleBinding cannot grant this.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n f-audit create serviceaccount volume-auditor
kubectl create clusterrole f-volume-auditor --verb=list --resource=persistentvolumes
kubectl create clusterrolebinding f-volume-auditor-binding --clusterrole=f-volume-auditor --serviceaccount=f-audit:volume-auditor
kubectl -n f-audit run volume-auditor --image=redis:7-alpine --overrides='{"spec":{"serviceAccountName":"volume-auditor"}}'
```

</details>
