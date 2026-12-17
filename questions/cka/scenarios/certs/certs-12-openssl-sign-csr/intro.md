Three files, three roles:

```text
app.csr   "I am app, here is my public key, please sign"
ca.key    the signer's secret
app.crt   the result
```

```text
openssl x509 -req -in app.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 365 -out app.crt
             │    │           └ who signs ────────────┘ └ invent a serial number
             │    └ the request
             └ input is a request, not a certificate
```
