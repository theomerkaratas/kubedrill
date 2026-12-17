# It does not need to be privileged

Deployment `scraper` in `security-35` runs privileged for no reason. Make it run unprivileged and forbid privilege escalation.

<details>
<summary>Hint</summary>

`privileged: false` and `allowPrivilegeEscalation: false`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n security-35 patch deploy scraper --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/securityContext","value":{"privileged":false,"allowPrivilegeEscalation":false}}]'
kubectl -n security-35 rollout status deploy scraper --timeout=180s
```

</details>
