The lab has no metrics-server, so you configure the HPA and the check reads it.

A **policy** limits how fast:

```text
scaleDown:
  policies:
  - type: Pods
    value: 1
    periodSeconds: 60
```
