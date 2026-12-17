TLS has two parts: a Secret with the certificate, and a `tls` section that says which hosts use it.

```text
tls:
- hosts: [secure.example.com]
  secretName: secure-tls
```
