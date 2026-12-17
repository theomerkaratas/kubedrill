Modern clients ignore the CN and look only at the **Subject Alternative Names**. A server certificate without SANs is useless.

When signing, extensions come from a small file:

```text
san.ext:
subjectAltName = DNS:one.local, DNS:two.local, IP:10.0.0.1

openssl x509 -req -in x.csr -CA ca.crt -CAkey ca.key -CAcreateserial \
  -extfile san.ext -out x.crt
```

If you forget `-extfile`, the command still succeeds and the certificate has **no SANs**. That is a classic trap.
