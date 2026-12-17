Comparing two long certificates by eye is hopeless. A **fingerprint** is a short hash of the whole certificate:

```text
openssl x509 -in x.crt -noout -fingerprint -sha256
sha256 Fingerprint=4A:91:...
```
