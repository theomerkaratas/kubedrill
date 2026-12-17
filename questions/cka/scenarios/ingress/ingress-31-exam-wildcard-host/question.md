# Wildcard host

Create Ingress `tenants` in Namespace `ix-tenants` which sends every first-level subdomain of `apps.example.com` (such as `acme.apps.example.com`) to Service `tenant-router` port 80.

No ingress controller is needed. Only the resource is checked.

<details>
<summary>Hint</summary>

The host may start with `*.`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: tenants, namespace: ix-tenants}
spec:
  rules:
    - host: "*.apps.example.com"
      http:
        paths:
          - {path: /, pathType: Prefix, backend: {service: {name: tenant-router, port: {number: 80}}}}
EOF
```

</details>
