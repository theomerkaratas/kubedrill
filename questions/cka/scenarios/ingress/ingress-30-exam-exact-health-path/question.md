# Exact health path

Create Ingress `probe` in Namespace `ix-health` which routes **only** the path `/healthz` of host `status.example.com` to Service `status` port 9000. `/healthz/debug` must not match.

No ingress controller is needed. Only the resource is checked.

<details>
<summary>Hint</summary>

There is more than one `pathType`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: probe, namespace: ix-health}
spec:
  rules:
    - host: status.example.com
      http:
        paths:
          - {path: /healthz, pathType: Exact, backend: {service: {name: status, port: {number: 9000}}}}
EOF
```

</details>
