# Redirect to another domain

Create an HTTPRoute `moved` in Namespace `gw33`, attached to Gateway `web`, for hostname `old.example.com`, which redirects to `new.example.com` with status `301`.

<details>
<summary>Hint 1</summary>

A rule with a `RequestRedirect` filter and no backend.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: moved, namespace: gw33}
spec:
  hostnames: [old.example.com]
  parentRefs: [{name: web}]
  rules:
    - filters:
        - type: RequestRedirect
          requestRedirect: {hostname: new.example.com, statusCode: 301}
EOF
```

The path is kept by default, so `/docs` on the old domain lands on `/docs` on the new one.

</details>
