# Split traffic 75/25

Gateway `shared-gw` exists in Namespace `j-ingress-gw` and accepts routes from all Namespaces. Services `storefront-v1` and `storefront-v2` (port `80`) exist in Namespace `j-storefront`.

Create HTTPRoute `storefront-split` in `j-storefront`, attached to that Gateway, which sends `75%` of the traffic to `storefront-v1` and `25%` to `storefront-v2`.

No Gateway controller runs in this lab, the object is checked.

<details>
<summary>Hint</summary>

Both backends go into the same rule, each with a `weight`. The `parentRefs` entry needs the Namespace of the Gateway.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: storefront-split, namespace: j-storefront}
spec:
  parentRefs: [{name: shared-gw, namespace: j-ingress-gw}]
  rules:
    - backendRefs:
        - {name: storefront-v1, port: 80, weight: 75}
        - {name: storefront-v2, port: 80, weight: 25}
EOF
```

</details>
