Something Ingress can't do by itself: **weighted backends**.

```text
backendRefs:
- {name: web-v1, port: 80, weight: 90}    9 of 10 requests
- {name: web-v2, port: 80, weight: 10}    1 of 10 requests
```
