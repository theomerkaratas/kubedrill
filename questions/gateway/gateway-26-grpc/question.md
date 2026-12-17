# Route gRPC traffic

Create a GRPCRoute `orders` in Namespace `gw26`, attached to Gateway `web`, which sends calls to the gRPC service `orders.OrderService` to Service `orders` port `50051`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

Same structure as an HTTPRoute, but the match is `method.service`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: GRPCRoute
metadata: {name: orders, namespace: gw26}
spec:
  parentRefs: [{name: web}]
  rules:
    - matches: [{method: {service: orders.OrderService}}]
      backendRefs: [{name: orders, port: 50051}]
EOF
```

There is also TLSRoute, TCPRoute and UDPRoute. They all attach to a Gateway the same way.

</details>
