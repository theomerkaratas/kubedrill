# Replace an Ingress with the Gateway API

Ingress `partner-ingress` in Namespace `k-partner` routes all HTTP traffic to Service `partner-svc` on port `80`. Move this to the Gateway API:

1. Create Gateway `partner-gw` in Namespace `k-gateway`: GatewayClass `nginx`, an HTTP listener on port `80` which allows routes from **all** Namespaces
2. Create HTTPRoute `partner-route` in Namespace `k-partner`, attached to that Gateway, with the same behaviour as the Ingress
3. Remove the Ingress

No Gateway controller runs in this lab, the objects are checked.

<details>
<summary>Hint</summary>

`allowedRoutes.namespaces.from` belongs to the listener, and a `parentRefs` entry can name another Namespace.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: partner-gw, namespace: k-gateway}
spec:
  gatewayClassName: nginx
  listeners:
    - name: http
      port: 80
      protocol: HTTP
      allowedRoutes: {namespaces: {from: All}}
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: partner-route, namespace: k-partner}
spec:
  parentRefs: [{name: partner-gw, namespace: k-gateway}]
  rules:
    - backendRefs: [{name: partner-svc, port: 80}]
EOF
kubectl -n k-partner delete ingress partner-ingress
```

</details>
