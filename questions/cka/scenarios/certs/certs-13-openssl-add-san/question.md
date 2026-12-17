# openssl: a certificate with SANs

`/course/ct13` contains `ca.crt`, `ca.key` and `shop.csr`. Issue `/course/ct13/shop.crt`, signed by the CA and valid for all three of:

- `shop.local`
- `shop.prod.svc`
- IP `10.96.50.5`

<details>
<summary>Hint 1</summary>

Write `san.ext` first, then pass it with `-extfile`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct13
echo "subjectAltName = DNS:shop.local, DNS:shop.prod.svc, IP:10.96.50.5" > san.ext
openssl x509 -req -in shop.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 365 -extfile san.ext -out shop.crt
openssl x509 -in shop.crt -noout -ext subjectAltName
```

Always read the result back with `-ext subjectAltName`.

</details>
