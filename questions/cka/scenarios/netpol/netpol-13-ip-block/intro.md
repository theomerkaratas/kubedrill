A NetworkPolicy selects Pods, then lists what is **allowed**. Once a direction is listed in `policyTypes`, everything not allowed in that direction is denied.

```text
ipBlock:
  cidr: 10.0.0.0/8
  except: [10.9.0.0/16]
```
