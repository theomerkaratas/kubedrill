A route may not send traffic to a Service in another Namespace just because it wants to. **The owner of the Service must allow it**, with a ReferenceGrant in the Service's Namespace:

```text
kind: ReferenceGrant        (apiVersion .../v1beta1, lives next to the Service)
spec:
  from:
  - {group: gateway.networking.k8s.io, kind: HTTPRoute, namespace: frontend}
  to:
  - {group: "", kind: Service}
```
