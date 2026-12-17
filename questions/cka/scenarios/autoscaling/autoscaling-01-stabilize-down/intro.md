The lab runs metrics-server, so about a minute after the HPA exists, `kubectl get hpa` shows the real usage instead of `<unknown>`. The check reads the HPA, so you don't have to generate load.

Traffic dips for a minute, the HPA removes Pods, traffic comes back. A **stabilization window** makes it wait.

```text
behavior:
  scaleDown:
    stabilizationWindowSeconds: 300
```
