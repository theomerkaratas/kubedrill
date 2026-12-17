# Egress to DNS only

Create NetworkPolicy `dns-only` in Namespace `npx-jobs`. Pods labelled `app=crunch` may make outgoing connections **only** to port `53`, over UDP and TCP.

<details>
<summary>Hint</summary>

An egress rule with only `ports` allows those ports to any destination.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: dns-only, namespace: npx-jobs}
spec:
  podSelector:
    matchLabels: {app: crunch}
  policyTypes: [Egress]
  egress:
    - ports:
        - {protocol: UDP, port: 53}
        - {protocol: TCP, port: 53}
EOF
```

</details>
