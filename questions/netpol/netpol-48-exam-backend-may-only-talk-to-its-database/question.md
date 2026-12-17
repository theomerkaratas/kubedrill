# Backend may only talk to its database

Create NetworkPolicy `backend-egress` in Namespace `npx-shop`. Pods `app=backend` may only connect to Pods `app=db` of the same Namespace on TCP `5432`, and to port `53` UDP for DNS.

<details>
<summary>Hint</summary>

Two egress rules: one with `to` and `ports`, one with only `ports`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: backend-egress, namespace: npx-shop}
spec:
  podSelector:
    matchLabels: {app: backend}
  policyTypes: [Egress]
  egress:
    - to:
        - podSelector:
            matchLabels: {app: db}
      ports:
        - {protocol: TCP, port: 5432}
    - ports:
        - {protocol: UDP, port: 53}
EOF
```

</details>
