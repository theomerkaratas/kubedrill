# One route on two Gateways

Create an HTTPRoute `status` in Namespace `gw35` which is attached to **both** Gateways `public` and `private`, and sends traffic to Service `status` port `80`.

<details>
<summary>Hint 1</summary>

Two items in `parentRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: status, namespace: gw35}
spec:
  parentRefs: [{name: public}, {name: private}]
  rules:
    - backendRefs: [{name: status, port: 80}]
EOF
```

Each Gateway reports separately in the route's status whether it accepted the route.

</details>
