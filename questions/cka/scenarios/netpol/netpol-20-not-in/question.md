# Everyone except guests

In Namespace `np20` the Pods `staff`, `bot` and `visitor` have the labels `role: staff`, `role: bot` and `role: guest`.

Pod `api` (label `app: api`) must accept traffic from the Pods in the Namespace **except those with `role: guest`**. The check sends real traffic.

<details>
<summary>Hint 1</summary>

`operator: NotIn`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: no-guests, namespace: np20}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - {podSelector: {matchExpressions: [{key: role, operator: NotIn, values: [guest]}]}}
EOF
```

`NotIn` also matches Pods that have no `role` label at all. Keep that in mind when you use it for security.

</details>
