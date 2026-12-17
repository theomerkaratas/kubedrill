A toleration lets a Pod onto a node with a matching taint.

```text
spec:
  tolerations:
  - {key: k, operator: Equal, value: v, effect: NoSchedule}
```
