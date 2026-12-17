# Keep five revisions

Deployment `api` in `workloads-37` should keep only `5` old ReplicaSets for rollbacks, and consider a rollout failed after `120` seconds without progress.

<details>
<summary>Hint</summary>

`revisionHistoryLimit` and `progressDeadlineSeconds`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n workloads-37 patch deploy api -p '{"spec":{"revisionHistoryLimit":5,"progressDeadlineSeconds":120}}'
```

</details>
