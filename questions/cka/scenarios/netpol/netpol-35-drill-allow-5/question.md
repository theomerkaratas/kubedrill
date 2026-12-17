# Drill: Allow one Pod on one port (5/5)

In Namespace `drnel35` there are Pods `job`, `store` and `guest`, each labelled `app: <name>`. Allow **only `job`** to reach `store` on port `7000`.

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
metadata: {name: allow-job, namespace: drnel35}
spec:
  podSelector: {matchLabels: {app: store}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector: {matchLabels: {app: job}}
      ports: [{protocol: TCP, port: 7000}]
EOF
```

Try the next repetition without looking at the solution.

</details>
