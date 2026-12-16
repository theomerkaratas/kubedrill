A NetworkPolicy selects Pods, then lists what is **allowed**. Once a direction is listed in `policyTypes`, everything not allowed in that direction is denied.

```text
ports:
- protocol: TCP
  port: 8000
  endPort: 8100     8000 to 8100, inclusive
```
