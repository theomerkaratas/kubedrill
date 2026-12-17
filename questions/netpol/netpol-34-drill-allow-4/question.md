# Drill: Allow one Pod on one port (4/5)

In Namespace `drnel34` there are Pods `front`, `auth` and `probe`, each labelled `app: <name>`. Allow **only `front`** to reach `auth` on port `9000`.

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
metadata: {name: allow-front, namespace: drnel34}
spec:
  podSelector: {matchLabels: {app: auth}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector: {matchLabels: {app: front}}
      ports: [{protocol: TCP, port: 9000}]
EOF
```

Try the next repetition without looking at the solution.

</details>
