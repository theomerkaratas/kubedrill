# Collect the signed certificate

CertificateSigningRequest `ct10-user` has been approved and signed. Save the issued certificate, **decoded**, to `/course/ct10/user.crt`.

<details>
<summary>Hint 1</summary>

It is in `.status.certificate`, base64 encoded.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get csr ct10-user -o jsonpath='{.status.certificate}' | base64 -d > /course/ct10/user.crt
```

Together with `user.key` this is a working login. What Omar may do with it is a separate question, answered by RBAC.

</details>
