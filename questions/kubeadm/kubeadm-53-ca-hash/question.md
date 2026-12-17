# Compute the CA hash by hand

Calculate the value for `--discovery-token-ca-cert-hash` from `/etc/kubernetes/pki/ca.crt` and write it, including the `sha256:` prefix, to `/course/kubeadm/53/hash.txt`.

<details>
<summary>Hint</summary>

`openssl x509 -pubkey`, `openssl pkey -pubin -outform der`, `openssl dgst -sha256`

</details>

<details>
<summary>Show solution</summary>

```bash
echo "sha256:$(openssl x509 -pubkey -in /etc/kubernetes/pki/ca.crt | openssl pkey -pubin -outform der | openssl dgst -sha256 -r | cut -d' ' -f1)" > /course/kubeadm/53/hash.txt
```

</details>
