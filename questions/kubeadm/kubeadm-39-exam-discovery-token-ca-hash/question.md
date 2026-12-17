# Discovery token CA hash

A colleague has a valid token but lost the value for `--discovery-token-ca-cert-hash`. Compute it from the cluster CA and write it to `/course/kubeadm-39/hash`, in the form `sha256:<hex>`.

<details>
<summary>Hint</summary>

It is the SHA-256 of the CA's public key in DER form. The kubeadm docs have the openssl pipeline, and a new join command also prints it.

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm token create --ttl 5m --print-join-command | grep -o 'sha256:[a-f0-9]*' > /course/kubeadm-39/hash
```

</details>
