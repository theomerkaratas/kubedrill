# Autoscale a StatefulSet

Create HPA `store` in `autoscaling-35` for **StatefulSet** `store`: 2 to 6 replicas, CPU `75%`.

<details>
<summary>Hint</summary>

`kubectl autoscale statefulset ...`, or set `scaleTargetRef.kind`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n autoscaling-35 autoscale statefulset store --min=2 --max=6 --cpu-percent=75
```

</details>
