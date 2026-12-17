The lab has no metrics-server, so you configure the HPA and the check reads it.

Traffic dips for a minute, the HPA removes Pods, traffic comes back. A **stabilization window** makes it wait.

```text
behavior:
  scaleDown:
    stabilizationWindowSeconds: 300
```
