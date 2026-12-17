A file on disk tells you what a server *should* serve. `s_client` connects and shows what it **does** serve:

```text
openssl s_client -connect host:port </dev/null         open TLS, then hang up
  | openssl x509 -out served.crt                       keep only the certificate
```
