The lab runs metrics-server, so about a minute after the HPA exists, `kubectl get hpa` shows the real usage instead of `<unknown>`. The check reads the HPA, so you don't have to generate load.

A **policy** limits how fast:

```text
scaleDown:
  policies:
  - type: Pods
    value: 1
    periodSeconds: 60
```
