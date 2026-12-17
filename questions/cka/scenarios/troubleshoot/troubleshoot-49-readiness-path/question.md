# Running but never ready

Deployment `docs` in `troubleshoot-49` is `Running` but `0/1`. Make it ready without removing the probe.

<details>
<summary>Hint</summary>

What does nginx answer on that path?

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n troubleshoot-49 patch deploy docs --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/path","value":"/"}]'
kubectl -n troubleshoot-49 rollout status deploy docs --timeout=180s
```

</details>
