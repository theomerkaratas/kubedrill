A NetworkPolicy selects Pods, then lists what is **allowed**. Once a direction is listed in `policyTypes`, everything not allowed in that direction is denied.

```text
podSelector: {}          every Pod here
policyTypes: [Egress]    and no egress rules  ⇒  all denied
```
