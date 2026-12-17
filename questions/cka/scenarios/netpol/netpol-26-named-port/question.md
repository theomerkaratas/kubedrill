# Allow a port by its name

Pod `api` (label `app: api`) in Namespace `np26` declares a container port named `public`. Allow Pod `client` (label `app: client`) to reach `api` on that port, **writing the port name in the policy, not the number**.

<details>
<summary>Hint 1</summary>

Find the name with `kubectl -n np26 get pod api -o yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: api-public, namespace: np26}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - {podSelector: {matchLabels: {app: client}}}
      ports: [{protocol: TCP, port: public}]
EOF
```

If the team moves the app to another port and keeps the name, the policy keeps working.

</details>
