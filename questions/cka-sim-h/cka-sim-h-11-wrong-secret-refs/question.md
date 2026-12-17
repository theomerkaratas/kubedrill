# Environment variables from the wrong Secret keys

Deployment `records-db` in Namespace `h-records` has `0` of `1` Pods ready.

Find the problems and fix them. Keep the names of the environment variables (`STORE_ROOT_PASSWORD`, `STORE_NAME`, `STORE_USER`, `STORE_PASSWORD`); you may change which Secret and key each one reads from. **Do not modify any existing Secret.**

<details>
<summary>Hint</summary>

`kubectl describe pod` names the first thing that is missing. Compare every `secretKeyRef` with `kubectl -n h-records describe secret`. There is more than one mistake.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n h-records patch deployment records-db --type=json -p '[
 {"op":"replace","path":"/spec/template/spec/containers/0/env/0/valueFrom/secretKeyRef","value":{"name":"records-root","key":"password"}},
 {"op":"replace","path":"/spec/template/spec/containers/0/env/1/valueFrom/secretKeyRef","value":{"name":"records-app","key":"database"}},
 {"op":"replace","path":"/spec/template/spec/containers/0/env/2/valueFrom/secretKeyRef","value":{"name":"records-app","key":"username"}},
 {"op":"replace","path":"/spec/template/spec/containers/0/env/3/valueFrom/secretKeyRef","value":{"name":"records-app","key":"password"}}]'
kubectl -n h-records rollout status deployment records-db --timeout=180s
```

</details>
