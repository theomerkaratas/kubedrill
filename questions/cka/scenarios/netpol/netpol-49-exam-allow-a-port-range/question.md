# Allow a port range

Pods `app=stream` in Namespace `npx-media` must accept TCP traffic on all ports from `30100` to `30200` and on nothing else. Create NetworkPolicy `stream-ports` with a **single** port entry.

<details>
<summary>Hint</summary>

`kubectl explain netpol.spec.ingress.ports`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: stream-ports, namespace: npx-media}
spec:
  podSelector:
    matchLabels: {app: stream}
  policyTypes: [Ingress]
  ingress:
    - ports:
        - {protocol: TCP, port: 30100, endPort: 30200}
EOF
```

</details>
