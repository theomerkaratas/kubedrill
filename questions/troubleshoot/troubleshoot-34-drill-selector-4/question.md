# Drill: The Service has no endpoints (4/5)

In Namespace `drtrt34` Deployment `users` is running, but Service `users` does not reach it. Fix the Service.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drtrt34 patch service users -p '{"spec":{"selector":{"app":"users"}}}'
```

Try the next repetition without looking at the solution.

</details>
