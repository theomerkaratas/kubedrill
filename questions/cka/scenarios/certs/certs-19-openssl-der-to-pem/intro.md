The same certificate can be stored in two ways:

```text
PEM   text, starts with -----BEGIN CERTIFICATE-----   what Kubernetes wants
DER   binary, unreadable in an editor                 what some tools hand you

openssl x509 -inform der -in x.der -out x.pem
             └ how to READ the input
```
