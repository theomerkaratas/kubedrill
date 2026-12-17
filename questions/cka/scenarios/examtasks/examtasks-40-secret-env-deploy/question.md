# Credentials for an app

In Namespace `examtasks-40` create Secret `db-login` with `password=s3cret-91`, and make Deployment `api` expose it as environment variable `DB_PASS`.

<details>
<summary>Hint</summary>

`env[].valueFrom.secretKeyRef`

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n examtasks-40"
$n create secret generic db-login --from-literal=password=s3cret-91
$n patch deployment api -p '{"spec":{"template":{"spec":{"containers":[{"name":"nginx","env":[{"name":"DB_PASS","valueFrom":{"secretKeyRef":{"name":"db-login","key":"password"}}}]}]}}}}'
$n rollout status deployment api --timeout=180s
```

</details>
