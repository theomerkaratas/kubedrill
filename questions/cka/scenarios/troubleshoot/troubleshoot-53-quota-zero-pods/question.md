# A Deployment that creates no Pods

Deployment `queue` in `troubleshoot-53` should run one Pod and creates none. Fix whatever in the Namespace is wrong; the Deployment itself is fine.

<details>
<summary>Hint</summary>

`kubectl describe rs`, then `kubectl get quota`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n troubleshoot-53 patch quota guard -p '{"spec":{"hard":{"pods":"5"}}}'
kubectl -n troubleshoot-53 rollout restart deploy queue
kubectl -n troubleshoot-53 rollout status deploy queue --timeout=180s
```

</details>
