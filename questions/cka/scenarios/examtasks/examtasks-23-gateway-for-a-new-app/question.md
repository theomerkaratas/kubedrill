# Deployment, Service, Gateway and route

In Namespace `team-vega` (a GatewayClass `lab` exists; this lab has no controller, so the objects are checked and no traffic flows):

1. Create Deployment `menu` with image `nginx:1.27-alpine`, 2 replicas
2. Expose it as ClusterIP Service `menu` on port `8080`, forwarding to port `80`
3. Create Gateway `vega-gw` of class `lab` with one HTTP listener named `web` on port `80`
4. Create HTTPRoute `menu` attached to that listener, for host `menu.vega.test`, sending path prefix `/menu` to the Service

<details>
<summary>Hint</summary>

Search "HTTPRoute" in the Kubernetes docs. `sectionName` in a parentRef selects one listener.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n team-vega create deployment menu --image=nginx:1.27-alpine --replicas=2
kubectl -n team-vega expose deployment menu --port=8080 --target-port=80
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: vega-gw, namespace: team-vega}
spec:
  gatewayClassName: lab
  listeners:
    - {name: web, port: 80, protocol: HTTP}
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: menu, namespace: team-vega}
spec:
  parentRefs: [{name: vega-gw, sectionName: web}]
  hostnames: [menu.vega.test]
  rules:
    - matches: [{path: {type: PathPrefix, value: /menu}}]
      backendRefs: [{name: menu, port: 8080}]
EOF
kubectl -n team-vega rollout status deployment menu --timeout=120s
```

</details>
