A Deployment selector is immutable, so a label that leaks into it breaks the next apply.

```text
labels:
- pairs: {env: prod}
  includeSelectors: false
```
