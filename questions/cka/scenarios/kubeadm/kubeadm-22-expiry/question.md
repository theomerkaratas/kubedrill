# When do the certificates expire?

Save the expiry overview of all kubeadm-managed certificates to `/course/ax22/certs.txt`.

<details>
<summary>Hint 1</summary>

It is a subcommand of `kubeadm certs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm certs check-expiration > /course/ax22/certs.txt
```

`kubeadm certs renew` is the matching command when the date gets close.

</details>
