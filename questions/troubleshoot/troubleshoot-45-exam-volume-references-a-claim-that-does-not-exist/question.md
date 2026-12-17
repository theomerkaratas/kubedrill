# Volume references a claim that does not exist

Deployment `wiki` in Namespace `tx-wiki` is stuck. A claim for its data already exists in the Namespace. Make the Deployment use it.

<details>
<summary>Hint</summary>

Compare `claimName` with `kubectl get pvc`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tx-wiki patch deploy wiki --type=json -p '[{"op":"replace","path":"/spec/template/spec/volumes/0/persistentVolumeClaim/claimName","value":"wiki-data"}]'
kubectl -n tx-wiki rollout status deploy wiki --timeout=180s
```

</details>
