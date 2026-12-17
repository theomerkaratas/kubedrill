# Drill: Allow one Pod on one port (1/5)

In Namespace `drnel31` there are Pods `web`, `api` and `test`, each labelled `app: <name>`. Allow **only `web`** to reach `api` on port `8080`.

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
metadata: {name: allow-web, namespace: drnel31}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector: {matchLabels: {app: web}}
      ports: [{protocol: TCP, port: 8080}]
EOF
```

Try the next repetition without looking at the solution.

</details>
