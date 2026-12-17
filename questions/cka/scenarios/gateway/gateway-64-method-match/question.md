# Writes go to the primary

Create HTTPRoute `rw` in `gateway-64` on Gateway `edge`: `POST` requests go to Service `primary` port `80`, all other requests to Service `replica` port `80`. Only the object is checked.

<details>
<summary>Hint</summary>

`matches: [{method: POST}]`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: rw, namespace: gateway-64}
spec:
  parentRefs: [{name: edge}]
  rules:
    - matches: [{method: POST}]
      backendRefs: [{name: primary, port: 80}]
    - backendRefs: [{name: replica, port: 80}]
YAML
```

</details>
