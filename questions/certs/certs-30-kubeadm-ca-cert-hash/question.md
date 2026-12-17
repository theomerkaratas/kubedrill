# kubeadm and openssl: the discovery hash

Compute the discovery hash of `/etc/kubernetes/pki/ca.crt` and write it to `/course/ct30/hash.txt`, in the form `sha256:<hash>`.

<details>
<summary>Hint 1</summary>

Run the pipeline from the lesson and put `sha256:` in front.

</details>

<details>
<summary>Show solution</summary>

```bash
echo "sha256:$(openssl x509 -in /etc/kubernetes/pki/ca.crt -noout -pubkey | openssl pkey -pubin -outform der | sha256sum | cut -d" " -f1)" > /course/ct30/hash.txt
cat /course/ct30/hash.txt
```

`kubeadm token create --print-join-command` computes the same value for you. Compare them.

</details>
