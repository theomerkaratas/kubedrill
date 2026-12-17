Every worker join command contains this:

```text
--discovery-token-ca-cert-hash sha256:8cb2de...
```

It is how the new node knows it is talking to the **right cluster**. It is the SHA-256 of the CA's public key, and you can compute it in four steps:

```text
openssl x509 -in ca.crt -noout -pubkey     1. take the public key out of the CA
  | openssl pkey -pubin -outform der       2. convert it to binary
  | sha256sum                              3. hash it
  | cut -d' ' -f1                          4. keep only the hash
```
