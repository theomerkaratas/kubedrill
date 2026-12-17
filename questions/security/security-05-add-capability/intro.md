Capabilities split root's powers into pieces, so you can grant one instead of all. They exist **only at container level**.

```text
containers:
- securityContext:
    capabilities:
      add: ["NET_ADMIN"]
```
