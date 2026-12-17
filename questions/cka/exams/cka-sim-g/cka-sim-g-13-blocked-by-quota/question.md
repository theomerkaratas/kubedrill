# A Deployment that does not fit its quota

Deployment `orders-api` in Namespace `g-orders` should run 3 replicas, and it doesn't.

Fix it so that all 3 Pods are running. Keep 3 replicas, **do not change the resource limits** of the Deployment, and **do not change the ResourceQuota** `cpu-mem-quota`.

<details>
<summary>Hint</summary>

`kubectl -n g-orders describe quota` and the events. If limits and quota are fixed, what is left? Remember that old and new Pods count together during a rolling update.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n g-orders"
$n describe quota
$n scale deployment orders-api --replicas=0
$n wait --for=delete pod -l app=orders-api --timeout=120s || true
$n set resources deployment orders-api --requests=cpu=200m,memory=200Mi
$n scale deployment orders-api --replicas=3
$n rollout status deployment orders-api --timeout=180s
```

</details>
