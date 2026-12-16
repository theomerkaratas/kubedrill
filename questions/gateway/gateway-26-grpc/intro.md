gRPC has its own route kind, which matches on **service and method** instead of paths:

```text
kind: GRPCRoute
rules:
- matches:
  - method: {service: orders.OrderService}
  backendRefs: [{name: orders, port: 50051}]
```
