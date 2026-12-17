# kubeadm: generate the whole pki directory

You work in `/course/ct24`, so the certificates of the running cluster are not touched.

Use kubeadm to generate **all** control plane certificates and keys into `/course/ct24/pki`. Then look at which CA signed `apiserver-etcd-client.crt`.

<details>
<summary>Hint 1</summary>

`kubeadm init phase certs all`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm init phase certs all --cert-dir /course/ct24/pki --kubernetes-version v1.35.0
openssl x509 -in /course/ct24/pki/apiserver-etcd-client.crt -noout -issuer
```

The issuer is `etcd-ca`, not `kubernetes`. etcd trusts only its own CA.

</details>
