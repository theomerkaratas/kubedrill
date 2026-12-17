An **HTTPRoute** attaches itself to a Gateway with `parentRefs`, and lists rules:

```text
parentRefs: [{name: web}]           which Gateway
hostnames:  [shop.example.com]      which host
rules:
- matches: [{path: {type: PathPrefix, value: /cart}}]
  backendRefs: [{name: cart, port: 80}]
```
