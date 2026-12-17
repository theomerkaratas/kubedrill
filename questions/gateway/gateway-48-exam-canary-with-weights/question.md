# Canary with weights

Create HTTPRoute `search` in Namespace `gx-search`, attached to Gateway `edge`, which sends `90`% of the traffic to Service `search-v1` and `10`% to `search-v2`, both on port 80.

The Gateway API CRDs are installed. No controller runs, so only the resources are checked.

<details>
<summary>Hint</summary>

`backendRefs[].weight`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: search, namespace: gx-search}
spec:
  parentRefs: [{name: edge}]
  rules:
    - backendRefs:
        - {name: search-v1, port: 80, weight: 90}
        - {name: search-v2, port: 80, weight: 10}
EOF
```

</details>
