# Lock down one Pod, not the Namespace

All Pods are in Namespace `np16` and have the label `app: <pod name>`. The check sends real traffic.

Pods `client`, `web` and `db` are running. Block **all incoming traffic to `db`**. `web` must stay reachable.

<details>
<summary>Hint 1</summary>

Select `db`, list `Ingress` in `policyTypes`, and write no `ingress` rules.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: lock-db, namespace: np16}
spec:
  podSelector: {matchLabels: {app: db}}
  policyTypes: [Ingress]
EOF
```

No rules means nothing is allowed, but only for the Pods the selector matches.

</details>
