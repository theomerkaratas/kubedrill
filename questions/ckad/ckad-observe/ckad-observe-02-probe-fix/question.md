# Repair wrong probes

The Pods of Deployment `portal` in Namespace `ckad-probe-fix` restart again and again, and are never ready. The application itself (`nginx`) is fine and listens on port `80`, serving `/`.

Fix the probes of the Deployment. Do not change the image. All Pods have to become ready.

<details>
<summary>Hint 1</summary>

`kubectl -n ckad-probe-fix describe pod -l app=portal` shows what the probes get back.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-probe-fix patch deployment portal --type=json -p '[
  {"op":"replace","path":"/spec/template/spec/containers/0/livenessProbe/httpGet/path","value":"/"},
  {"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/port","value":80}]'
kubectl -n ckad-probe-fix rollout status deployment/portal
```

`kubectl -n ckad-probe-fix describe pod -l app=portal` lists the failed probes in its events. The liveness probe asked for a path nginx does not serve (404), the readiness probe for a port nobody listens on.

</details>
