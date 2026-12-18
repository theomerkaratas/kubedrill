# A rollout that never finishes

Deployment `api` in Namespace `harder-01` should run 3 replicas, but its rollout never completes.

Get all 3 Pods ready.

**Constraints**
- Do **not** change the ResourceQuota
- Do **not** change the number of replicas or recreate the Deployment

<details>
<summary>Hint</summary>

Look at the Pods, then at the ReplicaSet events, then at the readiness of the container. Add up the quota before you pick a number.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n harder-01"
$n get resourcequota
$n set image deployment api web=nginx:1.27-alpine
$n set resources deployment api -c web --requests=cpu=300m,memory=32Mi
$n patch deployment api --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/path","value":"/"}]'
$n rollout status deployment api --timeout=180s
```

</details>
