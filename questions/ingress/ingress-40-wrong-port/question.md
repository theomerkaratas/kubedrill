# The wrong backend port

Ingress `store` in `ingress-40` answers 503. Its Service exists. Fix the Ingress; don't change the Service.

<details>
<summary>Hint</summary>

Compare with `kubectl get svc`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ingress-40 patch ingress store --type=json -p '[{"op":"replace","path":"/spec/rules/0/http/paths/0/backend/service/port/number","value":8088}]'
```

</details>
