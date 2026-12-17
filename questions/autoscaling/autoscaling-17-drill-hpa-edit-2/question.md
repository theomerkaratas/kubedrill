# Drill: Change the maximum of an HPA (2/5)

In Namespace `draug17` HPA `mail` allows too few replicas. Raise its maximum to **7**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n draug17 patch hpa mail -p '{"spec":{"maxReplicas":7}}'
```

Try the next repetition without looking at the solution.

</details>
