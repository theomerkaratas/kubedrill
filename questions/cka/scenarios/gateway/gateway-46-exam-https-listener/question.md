# HTTPS listener

Create Gateway `edge` in Namespace `gx-bank` with GatewayClass `lab`, and one listener `https` on port `443`, protocol `HTTPS`, hostname `bank.example.com`, terminating TLS with Secret `bank-tls`.

The Gateway API CRDs are installed. No controller runs, so only the resources are checked.

<details>
<summary>Hint</summary>

`listeners[].tls.mode` and `certificateRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: edge, namespace: gx-bank}
spec:
  gatewayClassName: lab
  listeners:
    - name: https
      port: 443
      protocol: HTTPS
      hostname: bank.example.com
      tls:
        mode: Terminate
        certificateRefs: [{name: bank-tls}]
EOF
```

</details>
