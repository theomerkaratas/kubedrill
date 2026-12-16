Something outside the cluster, like a CI pipeline, logs in with a **token** of a ServiceAccount. Tokens are issued on demand and expire:

```text
kubectl create token bot --duration=1h
```
