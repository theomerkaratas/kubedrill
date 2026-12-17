# An nginx that should serve on port 81

Deployment `lobby-web` in Namespace `i-lobby` fails to run. The application is meant to serve traffic on port `81`, with the configuration that the team put into a ConfigMap in that Namespace.

Troubleshoot and fix the Deployment.

<details>
<summary>Hint</summary>

`kubectl describe pod` first. When the Pod starts at all, look at what the probe checks.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n i-lobby patch deployment lobby-web --type=json -p '[
 {"op":"replace","path":"/spec/template/spec/volumes/0/configMap/name","value":"lobby-conf"},
 {"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/port","value":81}]'
kubectl -n i-lobby rollout status deployment lobby-web --timeout=180s
```

</details>
