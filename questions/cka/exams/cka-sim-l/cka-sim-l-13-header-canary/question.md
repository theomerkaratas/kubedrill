# Route by header

Gateway `front-gw` exists in Namespace `l-front-gw` and accepts routes from all Namespaces. Services `catalog` and `catalog-canary` (both port `8080`) exist in Namespace `l-catalog`.

Create HTTPRoute `catalog-route` in `l-catalog`, attached to that Gateway:

- requests with the header `X-Release: canary` go to `catalog-canary` on port `8080`
- all other requests go to `catalog` on port `8080`

No Gateway controller runs in this lab, the object is checked.

<details>
<summary>Hint</summary>

Two rules: one with `matches[].headers`, one with only `backendRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: catalog-route, namespace: l-catalog}
spec:
  parentRefs: [{name: front-gw, namespace: l-front-gw}]
  rules:
    - matches:
        - headers: [{name: X-Release, value: canary}]
      backendRefs: [{name: catalog-canary, port: 8080}]
    - backendRefs: [{name: catalog, port: 8080}]
EOF
```

</details>
