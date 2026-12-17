# Split traffic, with a header override

Gateway `edge` exists in Namespace `hard-traffic`. Create HTTPRoute `search` in that Namespace, attached to it, for host `search.example.test`:

- requests with header `x-preview: true` go to Service `search-next` on port `8080`, always
- all other requests are split: `90`% to Service `search-stable`, `10`% to `search-next`, both on port `8080`

Put the header rule first. No controller runs in this lab, only the resource is checked.

<details>
<summary>Hint</summary>

Two entries under `rules`. The first has `matches[].headers`, the second has two `backendRefs` with `weight`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: search, namespace: hard-traffic}
spec:
  parentRefs: [{name: edge}]
  hostnames: [search.example.test]
  rules:
    - matches:
        - headers:
            - {name: x-preview, value: "true"}
      backendRefs:
        - {name: search-next, port: 8080}
    - backendRefs:
        - {name: search-stable, port: 8080, weight: 90}
        - {name: search-next, port: 8080, weight: 10}
EOF
```

</details>
