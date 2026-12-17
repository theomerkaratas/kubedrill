When both levels set the same field, **the container wins**.

```text
pod:        runAsUser 1000
  app:      (nothing)        ──▶ 1000
  sidecar:  runAsUser 2000   ──▶ 2000
```
