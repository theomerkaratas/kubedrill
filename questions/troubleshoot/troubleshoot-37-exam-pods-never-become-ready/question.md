# Pods never become ready

The Pods of Deployment `search` in Namespace `tx-search` are `Running` but never `Ready`. Fix the Deployment. Don't remove the probe.

<details>
<summary>Hint</summary>

`kubectl describe pod` shows why the probe fails.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tx-search patch deploy search --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/port","value":80}]'
kubectl -n tx-search rollout status deploy search --timeout=120s
```

</details>
