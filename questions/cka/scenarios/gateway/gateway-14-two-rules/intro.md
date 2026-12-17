Each item under `rules` is a match and where to send it:

```text
rules:
- matches: [{path: {type: PathPrefix, value: /api}}]
  backendRefs: [{name: api, port: 8080}]
- matches: [{path: {type: PathPrefix, value: /}}]
  backendRefs: [{name: web, port: 80}]
```
