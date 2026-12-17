# Catch-all backend

Create Ingress `site` in Namespace `ix-site` which sends `www.example.com/` to Service `site` port 80, and **every request that matches no rule** to Service `not-found` port 80.

No ingress controller is needed. Only the resource is checked.

<details>
<summary>Hint</summary>

`spec.defaultBackend`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: site, namespace: ix-site}
spec:
  defaultBackend:
    service: {name: not-found, port: {number: 80}}
  rules:
    - host: www.example.com
      http:
        paths:
          - {path: /, pathType: Prefix, backend: {service: {name: site, port: {number: 80}}}}
EOF
```

</details>
