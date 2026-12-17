Mounted Secret files are readable by everyone in the container by default (`0644`). SSH and many databases refuse such keys.

```text
secret:
  secretName: key
  defaultMode: 0400
```
