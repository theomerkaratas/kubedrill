Capabilities are set per container, without the CAP_ prefix.

```text
securityContext:
  capabilities:
    add: ["NET_ADMIN"]
```
