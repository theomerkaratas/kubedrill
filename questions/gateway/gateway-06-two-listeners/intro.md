`listeners` is a list. Each entry needs its own **name**, and routes can later pick one by that name.

```text
listeners:
- {name: public,   protocol: HTTP, port: 80}
- {name: internal, protocol: HTTP, port: 8080}
```
