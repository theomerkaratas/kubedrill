```text
kubectl get csr X -o jsonpath='{.status.certificate}' | base64 -d > user.crt
```
