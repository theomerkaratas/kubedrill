Secret values are **base64 encoded, not encrypted**. Anyone who can read the Secret can read the value.

```text
kubectl get secret X -o jsonpath='{.data.key}' | base64 -d
```
