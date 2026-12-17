# Two hosts, one Ingress

Create Ingress `brands` in Namespace `ix-brand`: host `alpha.example.com` goes to Service `alpha` port 80, and host `beta.example.com` to Service `beta` port 80.

No ingress controller is needed. Only the resource is checked.

<details>
<summary>Hint</summary>

`rules` is a list.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: brands, namespace: ix-brand}
spec:
  rules:
    - host: alpha.example.com
      http:
        paths:
          - {path: /, pathType: Prefix, backend: {service: {name: alpha, port: {number: 80}}}}
    - host: beta.example.com
      http:
        paths:
          - {path: /, pathType: Prefix, backend: {service: {name: beta, port: {number: 80}}}}
EOF
```

</details>
