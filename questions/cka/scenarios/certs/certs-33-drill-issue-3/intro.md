The three steps you should be able to type from memory.

```text
openssl genrsa -out x.key 2048
openssl req -new -key x.key -subj "/CN=name" -out x.csr
openssl x509 -req -in x.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 90 -out x.crt
```
