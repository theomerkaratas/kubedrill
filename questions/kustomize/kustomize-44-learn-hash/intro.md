A classic trap: you edit a ConfigMap, apply it, and the app keeps the old value. Env vars are read **once, when the container starts**, and nothing told the Pods to restart.

`configMapGenerator` solves it by putting a hash of the content into the name:

```text
COLOR=blue   ──▶  theme-7t2k9f   ◀── Deployment points here
                     │
   change to green   │
                     ▼
COLOR=green  ──▶  theme-m4b8cd   ◀── Deployment points here now
                                     Pod template changed
                                     ⇒ Kubernetes rolls new Pods
```

New content, new name, new Pod template, automatic restart. The old ConfigMap stays behind, which also makes going back safe.
