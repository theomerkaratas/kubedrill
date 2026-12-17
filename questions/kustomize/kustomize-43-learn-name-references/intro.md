If you renamed a ConfigMap with search-and-replace, you would also have to find every Deployment that uses it.

Kustomize **understands the references**:

```text
before                          after  namePrefix: blue-

ConfigMap  settings             ConfigMap  blue-settings
Deployment web                  Deployment blue-web
  envFrom: settings   ────▶       envFrom: blue-settings   ◀── rewritten for you
```

This is the main difference from editing text. Kustomize knows that `configMapRef.name` points at a ConfigMap, and renames both ends together.
