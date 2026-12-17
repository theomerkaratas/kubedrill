Without a selector, Kubernetes does not manage the endpoints. **You** do, with an EndpointSlice linked by a label:

```text
Service legacy  ◀── kubernetes.io/service-name: legacy ── EndpointSlice ──▶ 10.50.0.9
```
