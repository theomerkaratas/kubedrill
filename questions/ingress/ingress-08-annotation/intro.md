The Ingress spec is deliberately small. Everything beyond it is configured with **annotations**, and each controller has its own:

```text
metadata:
  annotations:
    nginx.ingress.kubernetes.io/rewrite-target: /
```

This non-portability is one of the reasons Gateway API exists.
