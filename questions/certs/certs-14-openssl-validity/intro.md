`-days` sets the lifetime. `-checkend` asks a question about it, in **seconds**:

```text
openssl x509 -in x.crt -noout -dates              from when, until when
openssl x509 -in x.crt -noout -checkend 86400     will it still be valid in 1 day?
```
