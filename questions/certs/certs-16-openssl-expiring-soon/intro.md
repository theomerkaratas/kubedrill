`-checkend N` answers: *will this certificate have expired N seconds from now?*

```text
openssl x509 -in x.crt -noout -checkend 604800
Certificate will not expire      fine
Certificate will expire          act now
```

604800 seconds are 7 days.
