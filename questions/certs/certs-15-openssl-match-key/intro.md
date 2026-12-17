A certificate contains a **public key**. It belongs to exactly one private key. You can print the public key from both sides and compare:

```text
openssl x509 -in server.crt -noout -pubkey     from the certificate
openssl pkey -in some.key -pubout              from the private key
```

Same output: they are a pair.
