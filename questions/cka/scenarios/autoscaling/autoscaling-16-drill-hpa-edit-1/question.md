# Drill: Change the maximum of an HPA (1/5)

In Namespace `draug16` HPA `shop` allows too few replicas. Raise its maximum to **9**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n draug16 patch hpa shop -p '{"spec":{"maxReplicas":9}}'
```

Try the next repetition without looking at the solution.

</details>
