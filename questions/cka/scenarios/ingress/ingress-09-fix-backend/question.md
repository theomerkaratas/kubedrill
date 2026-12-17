# The Ingress that points nowhere

Ingress `store` in Namespace `ig09` answers with 503. The Service it should use exists in the same Namespace. Fix the Ingress. Do not change the Service.

<details>
<summary>Hint 1</summary>

Compare `kubectl -n ig09 get svc` with `kubectl -n ig09 describe ingress store`.

</details>

<details>
<summary>Hint 2</summary>

Both the name and the port are worth checking.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig09 get svc
kubectl -n ig09 patch ingress store --type=json -p '[{"op":"replace","path":"/spec/rules/0/http/paths/0/backend/service","value":{"name":"storefront","port":{"number":8080}}}]'
```

The name had a typo and the port was the container port instead of the Service port.

</details>
