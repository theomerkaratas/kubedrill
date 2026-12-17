A Service can have several ports. As soon as there is more than one, **every port needs a name**.

```text
ports:
- {name: http,    port: 80,   targetPort: 80}
- {name: metrics, port: 9090, targetPort: 9090}
```
