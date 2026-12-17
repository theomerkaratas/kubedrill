Everything in TLS starts with a **CA**. A CA is just two files:

```text
ca.key   private key   secret, used to SIGN other certificates
ca.crt   certificate   public, given to everybody who must TRUST them
```

You make them in two steps:

```text
openssl genrsa -out ca.key 2048
        └ make an RSA key        └ size in bits

openssl req -x509 -new -key ca.key -subj "/CN=my-ca" -days 365 -out ca.crt
        │   │          │           │                 └ valid for a year
        │   │          │           └ the name inside the certificate
        │   │          └ use this key
        │   └ output a finished certificate, signed by itself
        └ the "certificate request" tool
```

Without `-x509` the same command would only produce a *request*, waiting for somebody else to sign it.
