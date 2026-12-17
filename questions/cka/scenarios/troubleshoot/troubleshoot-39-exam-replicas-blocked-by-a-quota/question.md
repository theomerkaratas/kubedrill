# Replicas blocked by a quota

Deployment `worker` in Namespace `tx-team` should have 4 replicas but has only 2, and there are **no Pending Pods**. Find what stops it and fix it, without lowering the replica count.

<details>
<summary>Hint</summary>

Events of the ReplicaSet. Then `kubectl get resourcequota`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tx-team patch resourcequota team-quota -p '{"spec":{"hard":{"pods":"6"}}}'
kubectl -n tx-team rollout restart deploy worker
kubectl -n tx-team rollout status deploy worker --timeout=150s
```

</details>
