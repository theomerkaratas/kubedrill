# Route by header

Create HTTPRoute `app` in Namespace `gx-beta`, attached to Gateway `edge`: requests with header `x-env` equal to `beta` go to Service `app-beta`, all other requests to Service `app`. Both on port 80.

The Gateway API CRDs are installed. No controller runs, so only the resources are checked.

<details>
<summary>Hint</summary>

Two rules. A rule without `matches` catches the rest.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: app, namespace: gx-beta}
spec:
  parentRefs: [{name: edge}]
  rules:
    - matches: [{headers: [{name: x-env, value: beta}]}]
      backendRefs: [{name: app-beta, port: 80}]
    - backendRefs: [{name: app, port: 80}]
EOF
```

</details>
