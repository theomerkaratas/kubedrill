# One route, two hostnames

Create an HTTPRoute `shop` in Namespace `gw31`, attached to Gateway `web`, serving **both** `shop.example.com` and `shop.example.de`, sending traffic to Service `shop` port `80`.

<details>
<summary>Hint 1</summary>

Two items in `spec.hostnames`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: shop, namespace: gw31}
spec:
  hostnames: [shop.example.com, shop.example.de]
  parentRefs: [{name: web}]
  rules:
    - backendRefs: [{name: shop, port: 80}]
EOF
```

One route to maintain instead of two copies.

</details>
