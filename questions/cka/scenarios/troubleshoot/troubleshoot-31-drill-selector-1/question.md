# Drill: The Service has no endpoints (1/5)

In Namespace `drtrt31` Deployment `orders` is running, but Service `orders` does not reach it. Fix the Service.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drtrt31 patch service orders -p '{"spec":{"selector":{"app":"orders"}}}'
```

Try the next repetition without looking at the solution.

</details>
