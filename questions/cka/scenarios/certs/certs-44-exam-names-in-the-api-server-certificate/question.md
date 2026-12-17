# Names in the API server certificate

Clients will reach the API server through a new hostname soon, and you have to know which names are valid today. Write the output of openssl's **subjectAltName** extension of `/etc/kubernetes/pki/apiserver.crt` to `/course/certs-44/san`.

<details>
<summary>Hint</summary>

`openssl x509 -noout -ext subjectAltName`

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -noout -ext subjectAltName -in /etc/kubernetes/pki/apiserver.crt > /course/certs-44/san
```

</details>
