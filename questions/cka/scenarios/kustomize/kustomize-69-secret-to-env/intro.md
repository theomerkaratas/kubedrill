When a generated Secret gets a hash suffix, kustomize **rewrites every reference to it**. You write `db`, the cluster gets `db-7h2k9f`.

```text
envFrom:
- secretRef: {name: db}
```
