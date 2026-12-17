# A rollout without downtime

Configure Deployment `web` in `workloads-36` so that an update never takes a ready Pod away before its replacement is ready, and creates at most `1` extra Pod at a time.

<details>
<summary>Hint</summary>

`spec.strategy.rollingUpdate`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n workloads-36 patch deploy web -p '{"spec":{"strategy":{"rollingUpdate":{"maxSurge":1,"maxUnavailable":0}}}}'
```

</details>
