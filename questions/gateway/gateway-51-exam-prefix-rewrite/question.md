# Prefix rewrite

Create HTTPRoute `users` in Namespace `gx-api`, attached to Gateway `edge`. Requests below `/api/users` go to Service `users` port 80, with the matched prefix **replaced by** `/`.

The Gateway API CRDs are installed. No controller runs, so only the resources are checked.

<details>
<summary>Hint</summary>

Filter `URLRewrite` with `ReplacePrefixMatch`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: users, namespace: gx-api}
spec:
  parentRefs: [{name: edge}]
  rules:
    - matches: [{path: {type: PathPrefix, value: /api/users}}]
      filters:
        - type: URLRewrite
          urlRewrite:
            path: {type: ReplacePrefixMatch, replacePrefixMatch: /}
      backendRefs: [{name: users, port: 80}]
EOF
```

</details>
