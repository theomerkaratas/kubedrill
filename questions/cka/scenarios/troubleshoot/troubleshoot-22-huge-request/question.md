# Pending forever

Deployment `web` in Namespace `ts22` has been Pending since it was created. Make it run. It needs no more than `100m` CPU.

<details>
<summary>Hint 1</summary>

Compare `resources.requests` with what a node has.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts22 set resources deploy/web --requests=cpu=100m
kubectl -n ts22 rollout status deploy/web --timeout=180s
```

The request said `500` instead of `500m`: five hundred cores.

</details>
