# A Deployment that never stays up

Deployment `notice-web` in Namespace `l-notice` has `0` of `1` Pods up. The application serves on port `80` inside the container and is exposed on node port `31862`.

Troubleshoot and fix it. The Pod must be running and stable, without further restarts.

<details>
<summary>Hint</summary>

`kubectl describe pod`: look at the events. Then check every place where a port is written down.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n l-notice patch deployment notice-web --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/livenessProbe/httpGet/port","value":80},{"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/port","value":80}]'
kubectl -n l-notice rollout status deployment notice-web --timeout=180s
```

</details>
