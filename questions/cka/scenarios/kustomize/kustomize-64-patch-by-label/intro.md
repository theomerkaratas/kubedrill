A patch `target` can select by label instead of by name:

```text
patches:
- path: p.yaml
  target:
    kind: Deployment
    labelSelector: tier=backend
```
