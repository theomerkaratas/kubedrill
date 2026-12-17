# Drill: Allow one Pod on one port (3/5)

In Namespace `drnel33` there are Pods `worker`, `cache` and `shell`, each labelled `app: <name>`. Allow **only `worker`** to reach `cache` on port `6379`.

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
metadata: {name: allow-worker, namespace: drnel33}
spec:
  podSelector: {matchLabels: {app: cache}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector: {matchLabels: {app: worker}}
      ports: [{protocol: TCP, port: 6379}]
EOF
```

Try the next repetition without looking at the solution.

</details>
