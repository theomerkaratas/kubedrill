# Fit four Pods into a quota

Deployment `search-api` in Namespace `i-search` should run `4` replicas and doesn't. Fix it so that all 4 Pods are running.

Keep 4 replicas, **do not change the resource limits** of the Deployment, and **do not change ResourceQuota** `i-search-quota`.

<details>
<summary>Hint</summary>

`kubectl -n i-search describe quota`. Divide what the quota allows by the number of Pods. Old Pods count while a rolling update runs.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n i-search"
$n scale deployment search-api --replicas=0
$n wait --for=delete pod -l app=search-api --timeout=120s || true
$n set resources deployment search-api --requests=cpu=100m,memory=120Mi
$n scale deployment search-api --replicas=4
$n rollout status deployment search-api --timeout=180s
```

</details>
