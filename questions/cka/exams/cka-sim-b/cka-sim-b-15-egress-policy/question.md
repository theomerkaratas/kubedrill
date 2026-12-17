# Lock down egress

After an incident, the `worker` Pod in Namespace `project-cobra` must no longer be able to reach everything. Create a NetworkPolicy `np-worker` which allows the `worker` Pods **only** to:

- connect to `mysql` Pods on port `3306`
- connect to `memcached` Pods on port `11211`

Use the `app` Pod labels. For example, a connection from `worker` to `secrets-store` on port `8200` must stop working. You can test with `kubectl -n project-cobra exec worker -- wget -qO- -T 2 POD_IP:PORT`.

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
metadata: {name: np-worker, namespace: project-cobra}
spec:
  podSelector:
    matchLabels: {app: worker}
  policyTypes: [Egress]
  egress:
    - to: [{podSelector: {matchLabels: {app: mysql}}}]
      ports: [{protocol: TCP, port: 3306}]
    - to: [{podSelector: {matchLabels: {app: memcached}}}]
      ports: [{protocol: TCP, port: 11211}]
EOF
```

</details>
