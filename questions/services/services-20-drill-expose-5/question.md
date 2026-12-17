# Drill: Expose a Deployment (5/5)

In Namespace `drses20` Deployment `auth` exists. Expose it with a Service of the same name on port `8888`, forwarding to container port `80`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drses20 expose deployment auth --port=8888 --target-port=80
```

Try the next repetition without looking at the solution.

</details>
