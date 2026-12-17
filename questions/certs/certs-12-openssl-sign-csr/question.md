# openssl: sign a request with a CA

`/course/ct12` contains a CA (`ca.crt`, `ca.key`) and a request `app.csr`. Sign the request with the CA and save the certificate as `/course/ct12/app.crt`.

<details>
<summary>Hint 1</summary>

Copy the command from the lesson.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct12
openssl x509 -req -in app.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 365 -out app.crt
openssl verify -CAfile ca.crt app.crt
```

`openssl verify` is how you check your own work. On a kubeadm cluster this is exactly how you would issue a client certificate by hand, with `/etc/kubernetes/pki/ca.crt` and `ca.key`.

</details>
