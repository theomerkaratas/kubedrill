# Pod restarts every minute

The Pods of Deployment `indexer` in Namespace `search` are restarted again and again, although nginx itself is healthy and serves on port `80`.

Fix the cause.

**Constraints**
- Do **not** remove the liveness probe, it must stay an HTTP check on `/`
- Do **not** change the image or the number of replicas

<details>
<summary>Hint</summary>

`kubectl describe pod` and look for `Unhealthy` events.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n search patch deploy indexer --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/livenessProbe/httpGet/port","value":80}]'
```

</details>
