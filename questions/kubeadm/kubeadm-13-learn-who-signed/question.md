# Who signed this certificate?

Everything is in `/etc/kubernetes/pki`.

1. Who signed `apiserver.crt`? Write the CN of its **issuer** into `/course/ka13/apiserver-issuer.txt`
2. Who signed `etcd/server.crt`? Write the CN of its issuer into `/course/ka13/etcd-issuer.txt`

Only the name in each file, for example `my-ca`.

<details>
<summary>Hint 1</summary>

`openssl x509 -noout -issuer -in /etc/kubernetes/pki/apiserver.crt`

</details>

<details>
<summary>Hint 2</summary>

The output looks like `issuer=CN = something` or `issuer=CN=something`. You want the `something`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /etc/kubernetes/pki
openssl x509 -noout -subject -issuer -in apiserver.crt
openssl x509 -noout -subject -issuer -in etcd/server.crt

echo kubernetes > /course/ka13/apiserver-issuer.txt
echo etcd-ca > /course/ka13/etcd-issuer.txt
```

Two different issuers. When you see `x509: certificate signed by unknown authority`, this is the question to ask: which CA signed it, and which CA is the other side checking against?

</details>
