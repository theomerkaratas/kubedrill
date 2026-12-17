It works exactly like a ConfigMap, with `secretKeyRef` instead of `configMapKeyRef`:

```text
env:
- name: DB_PASSWORD
  valueFrom:
    secretKeyRef: {name: db, key: password}
```
