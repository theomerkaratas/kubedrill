```text
envFrom:                      ConfigMap           container env
- configMapRef:               COLOR: blue   ──▶   COLOR=blue
    name: settings            MODE:  dark   ──▶   MODE=dark
```

`envFrom` takes all keys at once. `env` with `valueFrom` takes them one by one.
