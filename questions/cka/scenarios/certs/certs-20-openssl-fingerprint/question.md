# openssl: fingerprint of a certificate

Save the **SHA-256 fingerprint** line of `/etc/kubernetes/pki/ca.crt`, exactly as openssl prints it, to `/course/ct20/fingerprint.txt`.

<details>
<summary>Hint 1</summary>

`-noout -fingerprint -sha256`

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -in /etc/kubernetes/pki/ca.crt -noout -fingerprint -sha256 > /course/ct20/fingerprint.txt
```

If two machines show the same fingerprint, they trust the same CA. That is a ten second answer to "is this node from the right cluster?".

</details>
