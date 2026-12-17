# Drill: Create an Ingress (4/5)

In Namespace `drins19` create an Ingress `grafana` that routes host `grafana.example.com`, path prefix `/`, to Service `grafana-svc` on port `3001`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drins19 create ingress grafana --rule="grafana.example.com/*=grafana-svc:3001"
```

Try the next repetition without looking at the solution.

</details>
