# Lock down outgoing traffic

Pods with label `app=billing` in Namespace `h-egress` may only talk to the database.

Create NetworkPolicy `billing-egress` in that Namespace which applies to those Pods, and allows outgoing traffic **only**:

- to Pods with label `app=ledger-db` in the same Namespace, on TCP `5432`
- to port `53`, UDP and TCP, so that DNS keeps working

<details>
<summary>Hint</summary>

Two entries under `egress`: one with `to` and `ports`, one with `ports` only.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: billing-egress, namespace: h-egress}
spec:
  podSelector: {matchLabels: {app: billing}}
  policyTypes: [Egress]
  egress:
    - to:
        - podSelector: {matchLabels: {app: ledger-db}}
      ports:
        - {protocol: TCP, port: 5432}
    - ports:
        - {protocol: UDP, port: 53}
        - {protocol: TCP, port: 53}
EOF
```

</details>
