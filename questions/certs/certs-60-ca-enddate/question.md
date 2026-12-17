# How long does the CA live?

Write the `notAfter` line of the cluster CA certificate to `/course/certs/60/ca-expiry.txt`.

<details>
<summary>Hint</summary>

`openssl x509 -noout -enddate`

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -in /etc/kubernetes/pki/ca.crt -noout -enddate > /course/certs/60/ca-expiry.txt
```

</details>
