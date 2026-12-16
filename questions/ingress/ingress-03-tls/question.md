# HTTPS on an Ingress

Ingress `secure` in Namespace `ig03` serves `secure.example.com` over plain HTTP. A TLS Secret `secure-tls` already exists. Make the Ingress use it for that host.

<details>
<summary>Hint 1</summary>

`kubectl -n ig03 edit ingress secure`

</details>

<details>
<summary>Hint 2</summary>

Add `spec.tls`, a list with `hosts` and `secretName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig03 patch ingress secure -p '{"spec":{"tls":[{"hosts":["secure.example.com"],"secretName":"secure-tls"}]}}'
```

The rules stay as they are. TLS is added next to them.

</details>
