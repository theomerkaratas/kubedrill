`immutable: true` makes a ConfigMap or Secret unchangeable. It protects against accidental edits in production.

```text
kubectl edit  ──▶  Forbidden: field is immutable
```

To change it you delete it and create it again. There is no switching it back.
