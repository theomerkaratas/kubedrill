# Nothing goes out

Create a NetworkPolicy `no-egress` in Namespace `np11` that denies **all outgoing** traffic of all Pods. Incoming traffic must stay unaffected.

<details>
<summary>Hint 1</summary>

Only `Egress` belongs in `policyTypes`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: no-egress, namespace: np11}
spec:
  podSelector: {}
  policyTypes: [Egress]
EOF
```

Adding `Ingress` to `policyTypes` would have blocked incoming traffic too.

</details>
