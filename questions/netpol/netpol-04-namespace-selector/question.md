# Payments only

Pod `db` in Namespace `np-data` listens on port `5432`. All incoming traffic to the Namespace is currently denied.

1. Create a NetworkPolicy named `allow-payments` in Namespace `np-data`
2. It must allow **all Pods from Namespaces labelled `team=payments`** to reach Pods labelled `app=db` on TCP port `5432`
3. No other Namespace may get access

<details>
<summary>Hint 1</summary>

Check how the Namespaces are labelled: `kubectl get ns --show-labels`

</details>

<details>
<summary>Hint 2</summary>

Use `namespaceSelector` inside `from`, without a `podSelector`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-payments
  namespace: np-data
spec:
  podSelector:
    matchLabels:
      app: db
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels:
              team: payments
      ports:
        - protocol: TCP
          port: 5432
EOF
```

A `podSelector` on its own only matches Pods in the policy's own Namespace. To allow traffic from elsewhere you need a `namespaceSelector`.

</details>
