# Approve a pending request

CertificateSigningRequest `ct08-user` is waiting. You have confirmed that it really comes from Omar. Approve it.

<details>
<summary>Hint 1</summary>

`kubectl certificate --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl certificate approve ct08-user
```

After approval the controller manager signs it, and the certificate appears in `.status.certificate`.

</details>
