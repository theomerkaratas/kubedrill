A **ConfigMap** is a bag of key/value pairs, kept outside the image, so the same image can run in dev and prod.

```text
ConfigMap settings        Pod
  COLOR: blue     ──▶     env vars   or   files
  MODE:  dark
```
