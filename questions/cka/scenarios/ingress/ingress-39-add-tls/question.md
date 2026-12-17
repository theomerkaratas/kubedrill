# Add TLS to an Ingress

Ingress `secure` in `ingress-39` serves `pay.kubedrill.local` over plain HTTP. Secret `pay-tls` exists. Make the Ingress terminate TLS for that host with it. Only the object is checked.

<details>
<summary>Hint</summary>

`spec.tls`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ingress-39 patch ingress secure --type=merge -p '{"spec":{"tls":[{"hosts":["pay.kubedrill.local"],"secretName":"pay-tls"}]}}'
```

</details>
