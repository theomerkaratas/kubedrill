# Share CPU between replicas

Deployment `render` in Namespace `wx-batch` requests far too much and none of its Pods can be scheduled. Change it so that **each** of its 3 replicas requests `100m` CPU and `64Mi` memory, for both its init container and its main container, and make sure all 3 become ready.

<details>
<summary>Hint</summary>

Init containers have their own requests, and they count for scheduling.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wx-batch patch deploy render -p '{"spec":{"template":{"spec":{"initContainers":[{"name":"warmup","resources":{"requests":{"cpu":"100m","memory":"64Mi"}}}],"containers":[{"name":"render","resources":{"requests":{"cpu":"100m","memory":"64Mi"}}}]}}}}'
kubectl -n wx-batch rollout status deploy render --timeout=180s
```

</details>
