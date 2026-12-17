`resourceFieldRef` is the same idea for requests and limits:

```text
valueFrom:
  resourceFieldRef:
    resource: limits.memory
    divisor: 1Mi
```
