# Running, but never Ready

Deployment `web` in Namespace `ts23` runs nginx, which listens on port `80`. The Pod is Running but never becomes Ready. Fix the cause, and keep a readiness probe.

<details>
<summary>Hint 1</summary>

`kubectl -n ts23 describe pod -l app=web` shows what the probe tried.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts23 patch deploy web --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/port","value":80}]'
kubectl -n ts23 rollout status deploy/web --timeout=180s
```

Deleting the probe would also have turned the Pod green, and would have hidden the next real problem.

</details>
