# kubeadm: API server certificate with an extra name

You work in `/course/ct23`, so the certificates of the running cluster are not touched.

The CA is already in `/course/ct23/pki`. Generate the **apiserver** certificate into that directory, so that it is also valid for `api.example.com` and `203.0.113.10`.

<details>
<summary>Hint 1</summary>

`--cert-dir /course/ct23/pki --kubernetes-version v1.35.0 --apiserver-cert-extra-sans=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm init phase certs apiserver --cert-dir /course/ct23/pki --kubernetes-version v1.35.0 --apiserver-cert-extra-sans=api.example.com,203.0.113.10
openssl x509 -in /course/ct23/pki/apiserver.crt -noout -ext subjectAltName
```

On a real cluster you would move the old `apiserver.crt` and `.key` away first, because kubeadm reuses files that already exist, and then restart the API server.

</details>
