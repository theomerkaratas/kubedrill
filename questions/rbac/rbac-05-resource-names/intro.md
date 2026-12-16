A rule can be narrowed to specific objects with `resourceNames`:

```text
- resources: [configmaps]
  verbs: [get, update]
  resourceNames: [feature-flags]    this one and no other
```
