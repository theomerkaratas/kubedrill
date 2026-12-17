When admission refuses a Pod that a **Deployment** wants to create, you see no Pod at all, not even a failing one. The message is on the ReplicaSet:

```text
kubectl describe replicaset   ──▶  events at the bottom
```
