# Drill: Expose a Deployment (1/5)

In Namespace `drses16` Deployment `web` exists. Expose it with a Service of the same name on port `8080`, forwarding to container port `80`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drses16 expose deployment web --port=8080 --target-port=80
```

Try the next repetition without looking at the solution.

</details>
