# Who signed it?

Write the **Common Name of the issuer** of `/etc/kubernetes/pki/etcd/server.crt` into `/course/ct02/issuer.txt`.

<details>
<summary>Hint 1</summary>

`-noout -issuer`

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -in /etc/kubernetes/pki/etcd/server.crt -noout -issuer
echo etcd-ca > /course/ct02/issuer.txt
```

Pointing a component at the wrong CA is a classic cause of `certificate signed by unknown authority`.

</details>
