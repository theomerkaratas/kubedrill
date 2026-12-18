# Add startup, readiness and liveness probes

Deployment `shop` in Namespace `ckad-probes-add` has a container `web` without probes. Add to that container:

- a **startup** probe: TCP check on port `80`, `periodSeconds: 2`, `failureThreshold: 30`
- a **readiness** probe: HTTP GET `/` on port `80`, `initialDelaySeconds: 3`, `periodSeconds: 5`
- a **liveness** probe: HTTP GET `/` on port `80`, `initialDelaySeconds: 10`, `periodSeconds: 10`, `failureThreshold: 2`

The rollout must complete.

<details>
<summary>Hint 1</summary>

Use `kubectl edit` or a `kubectl patch` that names the container.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-probes-add patch deployment shop -p '{"spec":{"template":{"spec":{"containers":[{"name":"web",
  "startupProbe":{"tcpSocket":{"port":80},"periodSeconds":2,"failureThreshold":30},
  "readinessProbe":{"httpGet":{"path":"/","port":80},"initialDelaySeconds":3,"periodSeconds":5},
  "livenessProbe":{"httpGet":{"path":"/","port":80},"initialDelaySeconds":10,"periodSeconds":10,"failureThreshold":2}}]}}}}'
kubectl -n ckad-probes-add rollout status deployment/shop
```

</details>
