A **Gateway** is the front door. Its `listeners` say what it accepts:

```text
spec:
  gatewayClassName: kubedrill
  listeners:
  - name: http
    protocol: HTTP
    port: 80
```
