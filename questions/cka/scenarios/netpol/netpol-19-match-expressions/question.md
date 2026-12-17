# Allow two environments with one selector

In Namespace `np19` the Pods `one`, `two` and `three` have the labels `env: staging`, `env: qa` and `env: dev`.

Create a policy so that Pod `api` (label `app: api`) accepts traffic **only from Pods with env `staging` or `qa`**. The check sends real traffic.

<details>
<summary>Hint 1</summary>

`operator: In`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: allow-envs, namespace: np19}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - {podSelector: {matchExpressions: [{key: env, operator: In, values: [staging, qa]}]}}
EOF
```

One selector, two values. Adding a third environment later is a one-word change.

</details>
