An overlay adds `namePrefix: prod-`, and you want to patch the Deployment. Is it called `web` or `prod-web`?

```text
base: web
   │
   ├─ 1. patches are applied      ◀── here it is still called  web
   │
   ├─ 2. namePrefix is applied
   ▼
output: prod-web
```

Within one kustomization, **patches run before the prefix is added**. So a patch always uses the name as it comes in from `resources`. The name you see in the cluster is the wrong one to write.
