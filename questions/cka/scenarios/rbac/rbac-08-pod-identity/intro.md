Every Pod runs as some ServiceAccount. If you say nothing, it is the one called `default`.

```text
spec:
  serviceAccountName: bot    ◀── now this Pod has bot's permissions
```
