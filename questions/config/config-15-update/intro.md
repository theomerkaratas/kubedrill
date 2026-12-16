You do not have to recreate a ConfigMap to change it:

```text
kubectl patch configmap X --type=merge -p '{"data":{"key":"value"}}'
```
