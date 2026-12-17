A LimitRange fills in values for containers that do not set their own.

```text
kind: LimitRange
spec:
  limits:
  - type: Container
    default:        {memory: ...}   # the limit
    defaultRequest: {memory: ...}   # the request
```
