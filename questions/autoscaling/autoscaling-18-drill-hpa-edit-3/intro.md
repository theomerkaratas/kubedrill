An existing object can be changed in place.

```text
kubectl edit hpa NAME
kubectl patch hpa NAME -p '{"spec":{"maxReplicas":N}}'
```
