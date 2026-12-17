# Lock down egress

After an incident, the `api` Pod in Namespace `project-mamba` must no longer be able to reach everything. Create a NetworkPolicy `np-api` which allows the `api` Pods **only** to:

- connect to `mongo` Pods on port `27017`
- connect to `queue` Pods on port `5672`

Use the `app` Pod labels. For example, a connection from `api` to `admin` on port `9000` must stop working. You can test with `kubectl -n project-mamba exec api -- wget -qO- -T 2 POD_IP:PORT`.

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
metadata: {name: np-api, namespace: project-mamba}
spec:
  podSelector:
    matchLabels: {app: api}
  policyTypes: [Egress]
  egress:
    - to: [{podSelector: {matchLabels: {app: mongo}}}]
      ports: [{protocol: TCP, port: 27017}]
    - to: [{podSelector: {matchLabels: {app: queue}}}]
      ports: [{protocol: TCP, port: 5672}]
EOF
```

</details>
