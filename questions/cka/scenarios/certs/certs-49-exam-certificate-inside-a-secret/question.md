# Certificate inside a Secret

Write the **expiry date** (the full `notAfter=...` line as openssl prints it) of the certificate stored in Secret `api-tls` in Namespace `tls-api` to `/course/certs-49/expiry`.

<details>
<summary>Hint</summary>

Extract `tls.crt`, decode it, pipe it into `openssl x509 -noout -enddate`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tls-api get secret api-tls -o jsonpath='{.data.tls\.crt}' | base64 -d | openssl x509 -noout -enddate > /course/certs-49/expiry
```

</details>
