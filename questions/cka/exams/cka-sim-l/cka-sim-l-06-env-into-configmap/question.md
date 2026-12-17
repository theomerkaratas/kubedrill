# Move an environment variable into a ConfigMap

Deployment `badge-web` in Namespace `l-badge` has the environment variable `BADGE_COLOR` hard-coded, and it changes all the time.

1. Create ConfigMap `badge-config` with `BADGE_COLOR=teal`
2. Change the Deployment so that the variable is read from this ConfigMap

<details>
<summary>Hint</summary>

`env[].valueFrom.configMapKeyRef`, or `envFrom`. `kubectl set env --from=configmap/...` does it in one line.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n l-badge"
$n create configmap badge-config --from-literal=BADGE_COLOR=teal
$n set env deployment badge-web --from=configmap/badge-config
$n rollout status deployment badge-web --timeout=180s
```

</details>
