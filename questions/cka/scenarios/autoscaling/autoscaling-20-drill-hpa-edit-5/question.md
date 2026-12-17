# Drill: Change the maximum of an HPA (5/5)

In Namespace `draug20` HPA `docs` allows too few replicas. Raise its maximum to **15**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n draug20 patch hpa docs -p '{"spec":{"maxReplicas":15}}'
```

Try the next repetition without looking at the solution.

</details>
