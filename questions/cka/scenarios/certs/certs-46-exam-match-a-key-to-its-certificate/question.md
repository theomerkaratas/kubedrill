# Match a key to its certificate

`/course/certs-46` contains `server.crt` and three private keys `k1.pem`, `k2.pem`, `k3.pem`. Only one key belongs to the certificate. Write its file name to `/course/certs-46/match`.

<details>
<summary>Hint</summary>

Compare the public key of the certificate with the public key of each key.

</details>

<details>
<summary>Show solution</summary>

```bash
for k in k1 k2 k3; do [ "$(openssl pkey -in /course/certs-46/$k.pem -pubout)" = "$(openssl x509 -in /course/certs-46/server.crt -noout -pubkey)" ] && echo $k.pem > /course/certs-46/match; done; true
```

</details>
