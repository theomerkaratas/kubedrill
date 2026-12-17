# Drill: Allow one Pod on one port (2/5)

In Namespace `drnel32` there are Pods `app`, `db` and `debug`, each labelled `app: <name>`. Allow **only `app`** to reach `db` on port `5432`.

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
metadata: {name: allow-app, namespace: drnel32}
spec:
  podSelector: {matchLabels: {app: db}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector: {matchLabels: {app: app}}
      ports: [{protocol: TCP, port: 5432}]
EOF
```

Try the next repetition without looking at the solution.

</details>
