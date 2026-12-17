# A StatefulSet stuck at its first Pod

StatefulSet `broker` in Namespace `e-events` should have 3 replicas, but only `broker-0` exists and it never becomes ready. The application is nginx on port 80.

Fix it so that all 3 replicas are ready. Keep a readiness probe.

<details>
<summary>Hint</summary>

A StatefulSet waits for a Pod to be ready before it creates the next one. After fixing the template, a Pod that was never ready has to be deleted by hand.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n e-events patch statefulset broker --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/port","value":80}]'
kubectl -n e-events delete pod broker-0
kubectl -n e-events rollout status statefulset broker --timeout=240s
```

</details>
