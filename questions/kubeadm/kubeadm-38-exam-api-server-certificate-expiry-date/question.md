# API server certificate expiry date

Write the expiry date of the kube-apiserver serving certificate to `/course/kubeadm-38/expiry`, in the format `YYYY-MM-DD` (UTC).

<details>
<summary>Hint</summary>

`kubeadm certs check-expiration`, or openssl on `/etc/kubernetes/pki/apiserver.crt`.

</details>

<details>
<summary>Show solution</summary>

```bash
date -u -d "$(openssl x509 -noout -enddate -in /etc/kubernetes/pki/apiserver.crt | cut -d= -f2)" +%F > /course/kubeadm-38/expiry
```

</details>
