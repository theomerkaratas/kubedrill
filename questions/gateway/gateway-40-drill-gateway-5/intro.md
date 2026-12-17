A Gateway is the entry point: a class, and listeners.

```text
kind: Gateway
spec:
  gatewayClassName: ...
  listeners:
  - {name: http, protocol: HTTP, port: 80}
```
