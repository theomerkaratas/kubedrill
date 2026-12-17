# When do the certificates expire?

Save the report that shows when the certificates of this control plane expire into `/course/kubeadm/52/expiry.txt`.

<details>
<summary>Hint</summary>

`kubeadm certs --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm certs check-expiration > /course/kubeadm/52/expiry.txt 2>&1
```

</details>
