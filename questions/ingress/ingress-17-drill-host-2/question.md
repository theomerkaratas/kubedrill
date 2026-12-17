# Drill: Create an Ingress (2/5)

In Namespace `drins17` create an Ingress `api` that routes host `api.example.com`, path prefix `/`, to Service `api-svc` on port `8080`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drins17 create ingress api --rule="api.example.com/*=api-svc:8080"
```

Try the next repetition without looking at the solution.

</details>
