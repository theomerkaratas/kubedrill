# Issue a certificate with a SAN

`/course/certs-50` contains a CA (`ca.crt`, `ca.key`). Issue a server certificate signed by it, valid for the DNS name `registry.lab.internal`, and save it as `/course/certs-50/registry.crt`, with its private key in `/course/certs-50/registry.key`.

<details>
<summary>Hint</summary>

`openssl req` for key and request, `openssl x509 -req` with `-extfile` for the SAN.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/certs-50
openssl req -newkey rsa:2048 -nodes -subj /CN=registry.lab.internal -keyout registry.key -out registry.csr
openssl x509 -req -in registry.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 90 -out registry.crt -extfile <(echo 'subjectAltName=DNS:registry.lab.internal')
```

</details>
