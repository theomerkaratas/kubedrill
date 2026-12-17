# Drill: Expose a Deployment (4/5)

In Namespace `drses19` Deployment `search` exists. Expose it with a Service of the same name on port `7070`, forwarding to container port `80`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drses19 expose deployment search --port=7070 --target-port=80
```

Try the next repetition without looking at the solution.

</details>
