# Which names is the API server valid for?

Save the **Subject Alternative Name** section of the API server's serving certificate to `/course/certs/54/sans.txt`.

<details>
<summary>Hint</summary>

`openssl x509 -noout -ext subjectAltName`

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -in /etc/kubernetes/pki/apiserver.crt -noout -ext subjectAltName > /course/certs/54/sans.txt
```

</details>
