# kubeadm: the certificate key

Generate a certificate key with kubeadm and save it to `/course/ct29/key.txt`. (Only generate it, do not upload anything.)

<details>
<summary>Hint 1</summary>

It is the first command in the lesson.

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm certs certificate-key > /course/ct29/key.txt
cat /course/ct29/key.txt
```

It is 32 random bytes in hex, so 64 characters. The uploaded certificates are deleted again after two hours.

</details>
