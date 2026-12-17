# Namespace and Pod selector combined

In Namespace `npx-db`, create NetworkPolicy `from-reporter` for Pods labelled `app=postgres`. Allow incoming traffic **only** from Pods labelled `role=reporter` which are **also** in a Namespace labelled `env=prod`.

<details>
<summary>Hint</summary>

One list item with two selectors is AND. Two list items are OR.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: from-reporter, namespace: npx-db}
spec:
  podSelector:
    matchLabels: {app: postgres}
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels: {env: prod}
          podSelector:
            matchLabels: {role: reporter}
EOF
```

</details>
