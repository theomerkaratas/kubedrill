# From Ingress to HTTPRoute

Team `shop` is replacing its Ingress with the Gateway API. The old Ingress is at `/course/sim-a/13/ingress.yaml`, and a Gateway `shop-gateway` already exists in Namespace `project-shop`.

1. Create an HTTPRoute `shop-router` in Namespace `project-shop`, attached to that Gateway, which replicates the routes and the host of the old Ingress
2. Extend it with path `/start`, which forwards to Service `app` if the header `x-client` is exactly `tablet`, and to Service `web` otherwise

This lab has the Gateway API resources but no controller, so the objects are checked and no traffic is routed.

<details>
<summary>Hint</summary>

A rule with a header match and a path match is more specific than a rule with only the path.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: shop-router, namespace: project-shop}
spec:
  parentRefs:
    - name: shop-gateway
  hostnames: ["shop.example.test"]
  rules:
    - matches: [{path: {type: PathPrefix, value: /web}}]
      backendRefs: [{name: web, port: 80}]
    - matches: [{path: {type: PathPrefix, value: /app}}]
      backendRefs: [{name: app, port: 80}]
    - matches: [{path: {type: PathPrefix, value: /start}, headers: [{type: Exact, name: x-client, value: tablet}]}]
      backendRefs: [{name: app, port: 80}]
    - matches: [{path: {type: PathPrefix, value: /start}}]
      backendRefs: [{name: web, port: 80}]
EOF
```

</details>
