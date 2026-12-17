# Drill: Change the maximum of an HPA (3/5)

In Namespace `draug18` HPA `feed` allows too few replicas. Raise its maximum to **12**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n draug18 patch hpa feed -p '{"spec":{"maxReplicas":12}}'
```

Try the next repetition without looking at the solution.

</details>
