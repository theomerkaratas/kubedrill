`kubeadm certs check-expiration` is the overview. For any single file, openssl tells you directly:

```text
openssl x509 -in file.crt -noout -enddate
```
