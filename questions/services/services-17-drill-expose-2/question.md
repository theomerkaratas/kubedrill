# Drill: Expose a Deployment (2/5)

In Namespace `drses17` Deployment `api` exists. Expose it with a Service of the same name on port `9000`, forwarding to container port `80`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drses17 expose deployment api --port=9000 --target-port=80
```

Try the next repetition without looking at the solution.

</details>
