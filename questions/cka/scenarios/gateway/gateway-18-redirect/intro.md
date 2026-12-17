**Filters** change what happens to a matching request. `RequestRedirect` doesn't call any backend at all:

```text
filters:
- type: RequestRedirect
  requestRedirect:
    scheme: https
    statusCode: 301
```
