# Both ends must agree

All Pods are in Namespace `np22` and have the label `app: <pod name>`. The check sends real traffic.

Policy `existing` denies all ingress and all egress in the Namespace. Keep it. Make `client` able to reach `api` on port `8080`. `api` must not be able to open a connection to `client`.

<details>
<summary>Hint 1</summary>

You need two policies: egress for `client`, ingress for `api`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: api-in, namespace: np22}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - {podSelector: {matchLabels: {app: client}}}
      ports: [{protocol: TCP, port: 8080}]
EOF
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: client-out, namespace: np22}
spec:
  podSelector: {matchLabels: {app: client}}
  policyTypes: [Egress]
  egress:
    - to:
        - podSelector: {matchLabels: {app: api}}
      ports: [{protocol: TCP, port: 8080}]
EOF
```

Replies on an established connection are allowed automatically. You only write rules for who *starts* it.

</details>
