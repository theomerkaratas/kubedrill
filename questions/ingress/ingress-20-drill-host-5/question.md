# Drill: Create an Ingress (5/5)

In Namespace `drins20` create an Ingress `docs` that routes host `docs.example.com`, path prefix `/`, to Service `docs-svc` on port `8000`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drins20 create ingress docs --rule="docs.example.com/*=docs-svc:8000"
```

Try the next repetition without looking at the solution.

</details>
