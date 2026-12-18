# Deployment never becomes ready

Deployment `consumer` in Namespace `hard-init` never becomes ready. Everything it depends on is supposed to be served by Deployment `rates-backend` in the same Namespace.

Make `consumer` ready.

**Constraints**
- Do **not** modify or recreate Deployment `consumer` or Deployment `rates-backend`

<details>
<summary>Hint</summary>

Read the command of the init container.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hard-init expose deploy rates-backend --name=rates-api --port=80
```

</details>
