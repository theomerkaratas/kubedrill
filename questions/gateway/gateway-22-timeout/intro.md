A rule can limit how long a request may take:

```text
rules:
- timeouts:
    request: 5s
  backendRefs: [...]
```
