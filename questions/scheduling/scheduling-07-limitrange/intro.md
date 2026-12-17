People forget to set requests and limits. A **LimitRange** fills them in when a Pod is created.

```text
Pod without resources  ──▶  admission: LimitRange  ──▶  Pod with the defaults
```

It only affects Pods created **after** it exists.
