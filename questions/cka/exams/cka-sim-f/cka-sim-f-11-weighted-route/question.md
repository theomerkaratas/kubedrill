# Split traffic 75/25

Gateway `store-gateway` and Services `store-v1` and `store-v2` already exist in Namespace `f-store`. (No controller runs in this lab, the objects are checked.)

Create HTTPRoute `store-route` in that Namespace, attached to the Gateway, which sends **75%** of the traffic to `store-v1` and **25%** to `store-v2`, both on port `80`.

<details>
<summary>Hint</summary>

One rule, two `backendRefs`, each with a `weight`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: store-route, namespace: f-store}
spec:
  parentRefs: [{name: store-gateway}]
  rules:
    - backendRefs:
        - {name: store-v1, port: 80, weight: 75}
        - {name: store-v2, port: 80, weight: 25}
EOF
```

</details>
