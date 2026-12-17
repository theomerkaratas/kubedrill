# TLS Secret for a web server

A certificate and key are in `/course/config-26/tls.crt` and `/course/config-26/tls.key`. Create the TLS Secret `shop-tls` from them in Namespace `cx-web`.

<details>
<summary>Hint</summary>

`kubectl create secret tls`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cx-web create secret tls shop-tls --cert=/course/config-26/tls.crt --key=/course/config-26/tls.key
```

</details>
