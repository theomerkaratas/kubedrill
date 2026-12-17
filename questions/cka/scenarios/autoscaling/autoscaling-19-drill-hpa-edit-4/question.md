# Drill: Change the maximum of an HPA (4/5)

In Namespace `draug19` HPA `pay` allows too few replicas. Raise its maximum to **6**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n draug19 patch hpa pay -p '{"spec":{"maxReplicas":6}}'
```

Try the next repetition without looking at the solution.

</details>
