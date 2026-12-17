A route attaches to a Gateway and sends matching requests to a Service.

```text
kind: HTTPRoute
spec:
  parentRefs: [{name: GATEWAY}]
  rules:
  - matches: [{path: {type: PathPrefix, value: /x}}]
    backendRefs: [{name: SERVICE, port: 80}]
```
