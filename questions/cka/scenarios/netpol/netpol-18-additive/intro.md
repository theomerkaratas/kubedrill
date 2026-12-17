If two policies select the same Pod, the allowed traffic is the **union** of both.

```text
policy A: allow web
policy B: allow worker   ──▶  web and worker get in
```
