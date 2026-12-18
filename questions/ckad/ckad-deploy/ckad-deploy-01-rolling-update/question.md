# Control a rolling update

Deployment `web` in Namespace `ckad-rolling-update` runs 4 replicas of `nginx:1.26-alpine` (container `web`).

Update it to `nginx:1.27-alpine` so that, during the update, **one** extra Pod may be created and **no** Pod may be unavailable. Wait until the rollout is complete.

<details>
<summary>Hint 1</summary>

The strategy is changed before the image. `kubectl patch` or `kubectl edit` both work.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-rolling-update patch deployment web -p '{"spec":{"strategy":{"type":"RollingUpdate","rollingUpdate":{"maxSurge":1,"maxUnavailable":0}}}}'
kubectl -n ckad-rolling-update set image deployment/web web=nginx:1.27-alpine
kubectl -n ckad-rolling-update rollout status deployment/web
```

</details>
