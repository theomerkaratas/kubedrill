# Route by method

Create HTTPRoute `orders` in Namespace `gx-orders`, attached to Gateway `edge`: `POST` requests to `/orders` go to Service `orders-write`, and `GET` requests to `/orders` go to Service `orders-read`. Both on port 80.

The Gateway API CRDs are installed. No controller runs, so only the resources are checked.

<details>
<summary>Hint</summary>

A match can have `path` and `method` together.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: orders, namespace: gx-orders}
spec:
  parentRefs: [{name: edge}]
  rules:
    - matches: [{path: {type: PathPrefix, value: /orders}, method: POST}]
      backendRefs: [{name: orders-write, port: 80}]
    - matches: [{path: {type: PathPrefix, value: /orders}, method: GET}]
      backendRefs: [{name: orders-read, port: 80}]
EOF
```

</details>
