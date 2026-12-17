# Lock down egress

After an incident, the `orders` Pod in Namespace `project-viper` must no longer be able to reach everything. Create a NetworkPolicy `np-orders` which allows the `orders` Pods **only** to:

- connect to `postgres` Pods on port `5432`
- connect to `redis` Pods on port `6379`

Use the `app` Pod labels. For example, a connection from `orders` to `billing` on port `7000` must stop working. You can test with `kubectl -n project-viper exec orders -- wget -qO- -T 2 POD_IP:PORT`.

<details>
<summary>Hint</summary>

Each port belongs to one destination, so you need two separate items under `egress`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: np-orders, namespace: project-viper}
spec:
  podSelector:
    matchLabels: {app: orders}
  policyTypes: [Egress]
  egress:
    - to: [{podSelector: {matchLabels: {app: postgres}}}]
      ports: [{protocol: TCP, port: 5432}]
    - to: [{podSelector: {matchLabels: {app: redis}}}]
      ports: [{protocol: TCP, port: 6379}]
EOF
```

</details>
