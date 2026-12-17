Mounted as a volume, **every key becomes a file**:

```text
ConfigMap settings          /etc/settings/
  COLOR: blue      ──▶        COLOR     (contains: blue)
  MODE:  dark      ──▶        MODE      (contains: dark)
```

Unlike env vars, mounted files are updated when the ConfigMap changes, after a short delay.
