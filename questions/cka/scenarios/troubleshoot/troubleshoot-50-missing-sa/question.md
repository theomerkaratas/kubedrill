# A ServiceAccount that does not exist

Deployment `audit` in `troubleshoot-50` has no Pods at all, not even Pending ones. Fix it without changing the Deployment.

<details>
<summary>Hint</summary>

`kubectl describe rs`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n troubleshoot-50 create serviceaccount auditor
kubectl -n troubleshoot-50 rollout restart deploy audit
kubectl -n troubleshoot-50 rollout status deploy audit --timeout=180s
```

</details>
