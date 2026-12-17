# Backend port is wrong

Requests to `docs.example.com` fail. Ingress `docs` in Namespace `ix-docs` doesn't match its Service. Fix the **Ingress**.

No ingress controller is needed. Only the resource is checked.

<details>
<summary>Hint</summary>

Compare the backend port with `kubectl get svc`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ix-docs patch ingress docs --type=json -p '[{"op":"replace","path":"/spec/rules/0/http/paths/0/backend/service/port/number","value":8088}]'
```

</details>
