# openssl: choose how long it lives

Sign `/course/ct14/temp.csr` with the CA in the same directory. The certificate `/course/ct14/temp.crt` must be valid for **30 days**.

<details>
<summary>Hint 1</summary>

`-days 30`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct14
openssl x509 -req -in temp.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 30 -out temp.crt
openssl x509 -in temp.crt -noout -dates
```

Without `-days`, `openssl x509` also uses 30 days, but never rely on a default for an expiry date.

</details>
