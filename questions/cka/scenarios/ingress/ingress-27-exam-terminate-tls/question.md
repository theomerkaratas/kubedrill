# Terminate TLS

Ingress `portal` in Namespace `ix-bank` serves `portal.example.com` over plain HTTP. Add TLS for that host, using the existing Secret `portal-tls`.

No ingress controller is needed. Only the resource is checked.

<details>
<summary>Hint</summary>

`spec.tls` is a list with `hosts` and `secretName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ix-bank patch ingress portal -p '{"spec":{"tls":[{"hosts":["portal.example.com"],"secretName":"portal-tls"}]}}'
```

</details>
