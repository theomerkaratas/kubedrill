# Drill: The Service has no endpoints (3/5)

In Namespace `drtrt33` Deployment `catalog` is running, but Service `catalog` does not reach it. Fix the Service.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drtrt33 patch service catalog -p '{"spec":{"selector":{"app":"catalog"}}}'
```

Try the next repetition without looking at the solution.

</details>
