By default every new connection may land on a different Pod. For an app that keeps sessions in memory, that logs users out.

```text
sessionAffinity: ClientIP     same client IP  ⇒  same Pod
```
