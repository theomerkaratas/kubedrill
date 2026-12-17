# Open one Pod under a default deny

All Pods are in Namespace `np17` and have the label `app: <pod name>`. The check sends real traffic.

Namespace `np17` has a policy `default-deny-ingress`. Keep it. Make `web` reachable **from everywhere**, while `db` stays closed.

<details>
<summary>Hint 1</summary>

A new policy selecting `web`, with `ingress: [{}]`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: web-open, namespace: np17}
spec:
  podSelector: {matchLabels: {app: web}}
  policyTypes: [Ingress]
  ingress: [{}]
EOF
```

`[{}]` and `[]` differ by two characters and mean the opposite.

</details>
