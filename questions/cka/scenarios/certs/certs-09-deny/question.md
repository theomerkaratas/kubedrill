# Deny a suspicious request

CertificateSigningRequest `ct09-user` appeared overnight and nobody knows who sent it. Deny it. Keep the object for the audit.

<details>
<summary>Hint 1</summary>

Not `kubectl delete`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl certificate deny ct09-user
```

Deleting it would have removed the evidence.

</details>
