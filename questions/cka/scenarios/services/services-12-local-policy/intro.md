```text
externalTrafficPolicy: Cluster   any node forwards to any Pod, client IP is lost
externalTrafficPolicy: Local     only to Pods on that node, client IP is kept
```
