Certificates are often embedded, base64 encoded, as `client-certificate-data`. kubectl hides them unless you add `--raw`.

```text
kubectl config view --raw -o jsonpath='{.users[0].user.client-certificate-data}' | base64 -d
```
