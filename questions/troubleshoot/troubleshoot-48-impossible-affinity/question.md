# Affinity for a node that does not exist

Deployment `meter` in `troubleshoot-48` is Pending. It should run on `cka-worker`. Fix the Deployment; do not label any node.

<details>
<summary>Hint</summary>

Compare the value in the affinity with `kubectl get nodes`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n troubleshoot-48 get deploy meter -o yaml | sed 's/cka-wroker/cka-worker/' | kubectl apply -f -
kubectl -n troubleshoot-48 rollout status deploy meter --timeout=180s
```

</details>
