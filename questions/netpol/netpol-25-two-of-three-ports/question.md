# Two ports open, one closed

All Pods are in Namespace `np25` and have the label `app: <pod name>`. The check sends real traffic.

Pod `api` listens on `8080`, `9090` and `9999` (the debug port). Allow `client` to reach it on **8080 and 9090 only**.

<details>
<summary>Hint 1</summary>

Two entries under `ports`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: api-ports, namespace: np25}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - {podSelector: {matchLabels: {app: client}}}
      ports: [{protocol: TCP, port: 8080}, {protocol: TCP, port: 9090}]
EOF
```

Leaving out `ports` entirely would have opened all three.

</details>
