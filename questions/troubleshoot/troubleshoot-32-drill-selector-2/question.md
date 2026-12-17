# Drill: The Service has no endpoints (2/5)

In Namespace `drtrt32` Deployment `billing` is running, but Service `billing` does not reach it. Fix the Service.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drtrt32 patch service billing -p '{"spec":{"selector":{"app":"billing"}}}'
```

Try the next repetition without looking at the solution.

</details>
