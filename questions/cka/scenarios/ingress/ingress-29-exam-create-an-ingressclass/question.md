# Create an IngressClass

Create IngressClass `ix-internal` with controller `example.com/internal-proxy`. Then create Ingress `wiki` in Namespace `ix-int`, using that class, for host `wiki.internal` and Service `wiki` port 80.

No ingress controller is needed. Only the resource is checked.

<details>
<summary>Hint</summary>

`spec.ingressClassName`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: IngressClass
metadata: {name: ix-internal}
spec: {controller: example.com/internal-proxy}
EOF
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: wiki, namespace: ix-int}
spec:
  ingressClassName: ix-internal
  rules:
    - host: wiki.internal
      http:
        paths:
          - {path: /, pathType: Prefix, backend: {service: {name: wiki, port: {number: 80}}}}
EOF
```

</details>
