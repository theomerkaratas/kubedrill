# Route one hostname through a Gateway

Gateway `edge-gw` and Service `portal-svc` exist in Namespace `h-edge`. (No controller runs in this lab, the objects are checked.)

Create HTTPRoute `portal-route` in that Namespace which sends traffic from `edge-gw` to `portal-svc` on port `80`, **only** for requests with the hostname `portal.kubedrill.localhost`.

<details>
<summary>Hint</summary>

`spec.hostnames` sits next to `spec.parentRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: portal-route, namespace: h-edge}
spec:
  parentRefs: [{name: edge-gw}]
  hostnames: [portal.kubedrill.localhost]
  rules:
    - backendRefs: [{name: portal-svc, port: 80}]
EOF
```

</details>
