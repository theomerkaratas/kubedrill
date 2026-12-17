# Migrate an Ingress

Ingress `shop` in Namespace `gx-shop` is being replaced by the Gateway API. Create HTTPRoute `shop` which attaches to Gateway `edge` and routes **the same host, paths and backends**. Leave the Ingress in place.

The Gateway API CRDs are installed. No controller runs, so only the resources are checked.

<details>
<summary>Hint</summary>

`kubectl get ingress shop -o yaml` has everything you need. `Prefix` becomes `PathPrefix`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: shop, namespace: gx-shop}
spec:
  parentRefs: [{name: edge}]
  hostnames: [shop.example.com]
  rules:
    - matches: [{path: {type: PathPrefix, value: /cart}}]
      backendRefs: [{name: cart, port: 8080}]
    - matches: [{path: {type: PathPrefix, value: /}}]
      backendRefs: [{name: web, port: 80}]
EOF
```

</details>
