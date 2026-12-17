# Put a certificate into the cluster

Create TLS Secret `portal-tls` in `certs-52` from `/course/certs/52/cert.pem` and `/course/certs/52/key.pem`.

<details>
<summary>Hint</summary>

`kubectl create secret tls`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n certs-52 create secret tls portal-tls --cert=/course/certs/52/cert.pem --key=/course/certs/52/key.pem
```

</details>
