# Raise the ceiling

A campaign starts tomorrow. Allow HPA `shop` in `autoscaling-32` to scale up to `25` replicas. Change nothing else.

<details>
<summary>Hint</summary>

`kubectl patch hpa`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n autoscaling-32 patch hpa shop -p '{"spec":{"maxReplicas":25}}'
```

</details>
