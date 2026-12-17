# Who signed the kubelet's client certificate?

Write the issuer of `/etc/kubernetes/pki/apiserver-kubelet-client.crt` to `/course/certs/57/issuer.txt`, as openssl prints it.

<details>
<summary>Hint</summary>

`openssl x509 -noout -issuer`

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -in /etc/kubernetes/pki/apiserver-kubelet-client.crt -noout -issuer > /course/certs/57/issuer.txt
```

</details>
