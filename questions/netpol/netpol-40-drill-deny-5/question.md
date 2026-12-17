# Drill: Deny all ingress to a Namespace (5/5)

In Namespace `drnel40` create a NetworkPolicy `no-ingress` that blocks **all incoming traffic to all Pods**. The check sends real traffic.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: no-ingress, namespace: drnel40}
spec:
  podSelector: {}
  policyTypes: [Ingress]
EOF
```

Try the next repetition without looking at the solution.

</details>
