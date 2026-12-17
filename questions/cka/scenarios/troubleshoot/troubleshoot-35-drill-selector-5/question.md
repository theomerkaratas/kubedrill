# Drill: The Service has no endpoints (5/5)

In Namespace `drtrt35` Deployment `search` is running, but Service `search` does not reach it. Fix the Service.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drtrt35 patch service search -p '{"spec":{"selector":{"app":"search"}}}'
```

Try the next repetition without looking at the solution.

</details>
