# Lock down egress without breaking DNS

Pod `app` in Namespace `hard-ledger` may currently connect anywhere. Create a NetworkPolicy named `app-egress` so that it can only:

- reach Pods labelled `role=db` on TCP `5432`
- resolve names through the cluster DNS (UDP and TCP `53`, in `kube-system`)

`app` must still be able to connect to `http://db:5432`. It must no longer reach Pod `cache` on `6379`, nor port `9000` of the database Pod.

**Constraints**
- Do **not** change any Pod or Service
- No policy may restrict other Pods

<details>
<summary>Hint</summary>

Two egress rules: one with a podSelector and port 5432, one for kube-system and port 53. `kubernetes.io/metadata.name` labels every Namespace.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: app-egress
  namespace: hard-ledger
spec:
  podSelector:
    matchLabels: {role: app}
  policyTypes: [Egress]
  egress:
    - to:
        - podSelector:
            matchLabels: {role: db}
      ports:
        - {port: 5432, protocol: TCP}
    - to:
        - namespaceSelector:
            matchLabels: {kubernetes.io/metadata.name: kube-system}
      ports:
        - {port: 53, protocol: UDP}
        - {port: 53, protocol: TCP}
EOF
```

</details>
