# Redirect to HTTPS

Create HTTPRoute `to-https` in Namespace `gx-www`, attached to Gateway `edge`, which redirects every request to the same URL with scheme `https`, using status code `301`.

The Gateway API CRDs are installed. No controller runs, so only the resources are checked.

<details>
<summary>Hint</summary>

A filter of type `RequestRedirect`. No backend is needed.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: to-https, namespace: gx-www}
spec:
  parentRefs: [{name: edge}]
  rules:
    - filters:
        - type: RequestRedirect
          requestRedirect: {scheme: https, statusCode: 301}
EOF
```

</details>
