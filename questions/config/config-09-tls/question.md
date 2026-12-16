# A TLS Secret

A certificate and key are waiting in `/course/cf09/` (`site.crt`, `site.key`). Create a TLS Secret `site-tls` in Namespace `cf09` from them.

<details>
<summary>Hint 1</summary>

`kubectl create secret --help` lists three kinds.

</details>

<details>
<summary>Hint 2</summary>

`kubectl create secret tls NAME --cert=... --key=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cf09 create secret tls site-tls --cert=/course/cf09/site.crt --key=/course/cf09/site.key
```

kubectl checks that the key belongs to the certificate before it creates the Secret.

</details>
