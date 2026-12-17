`replacements` takes a field from a **source** and writes it into a **target**:

```text
replacements:
- source: {kind: ConfigMap, name: a, fieldPath: data.x}
  targets:
  - select: {kind: Deployment, name: b}
    fieldPaths: [spec.path.to.field]
```
