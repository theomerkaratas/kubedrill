# This Pod may call one service only

All Pods are in Namespace `np21` and have the label `app: <pod name>`. The check sends real traffic.

Pod `client` must be able to open connections **only to Pod `api` on port 8080**. It must not reach `other`. (The check uses Pod IPs, so DNS does not matter here.)

<details>
<summary>Hint 1</summary>

`policyTypes: [Egress]` with one `to` and one `ports` entry.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: client-egress, namespace: np21}
spec:
  podSelector: {matchLabels: {app: client}}
  policyTypes: [Egress]
  egress:
    - to:
        - podSelector: {matchLabels: {app: api}}
      ports: [{protocol: TCP, port: 8080}]
EOF
```

In a real cluster you would almost always allow port 53 as well, or the Pod cannot resolve any names.

</details>
