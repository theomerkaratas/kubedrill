# Refuse a request

CertificateSigningRequest `certs-55-suspicious` asks for a client certificate nobody requested. Deny it.

<details>
<summary>Hint</summary>

`kubectl certificate --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl certificate deny certs-55-suspicious
```

</details>
