# Read a certificate

Write the **Common Name** (the value after `CN=`, nothing else) of the certificate `/etc/kubernetes/pki/apiserver.crt` into `/course/ct01/cn.txt`.

<details>
<summary>Hint 1</summary>

`openssl x509 -in ... -noout -subject`

</details>

<details>
<summary>Show solution</summary>

```bash
echo kube-apiserver > /course/ct01/cn.txt
openssl x509 -in /etc/kubernetes/pki/apiserver.crt -noout -subject
```

`-noout -subject` prints only the line you need. `-text` prints everything.

</details>
