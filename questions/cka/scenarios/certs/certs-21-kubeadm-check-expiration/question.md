# kubeadm: when do my certificates expire?

Save the full expiry report of this cluster's certificates to `/course/ct21/report.txt`.

<details>
<summary>Hint 1</summary>

Redirect the output of the command from the lesson.

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm certs check-expiration > /course/ct21/report.txt
cat /course/ct21/report.txt
```

`kubeadm upgrade` renews the top table as a side effect. A cluster that is not upgraded for a year stops working, which is why this command matters.

</details>
