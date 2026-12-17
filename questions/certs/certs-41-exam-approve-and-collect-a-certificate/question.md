# Approve and collect a certificate

CertificateSigningRequest `cx-deniz` is waiting. Approve it and save the issued certificate, PEM encoded, to `/course/certs-41/deniz.crt`.

<details>
<summary>Hint</summary>

`kubectl certificate approve`, then `.status.certificate` is base64.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl certificate approve cx-deniz
for i in $(seq 20); do c=$(kubectl get csr cx-deniz -o jsonpath='{.status.certificate}'); [ -n "$c" ] && break; sleep 2; done
base64 -d <<<"$c" > /course/certs-41/deniz.crt
```

</details>
