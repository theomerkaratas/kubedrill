# Allow one app from one Namespace

In Namespace `e-db`, create NetworkPolicy `postgres-access` for the Pods labelled `app=postgres`. It must allow incoming TCP traffic on port `5432` only from Pods that are **both**:

- labelled `role=api`, **and**
- in Namespace `e-backend`

<details>
<summary>Hint</summary>

One `from` entry with two selectors is AND. Two entries are OR.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: postgres-access, namespace: e-db}
spec:
  podSelector: {matchLabels: {app: postgres}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels: {kubernetes.io/metadata.name: e-backend}
          podSelector:
            matchLabels: {role: api}
      ports:
        - {protocol: TCP, port: 5432}
EOF
```

</details>
