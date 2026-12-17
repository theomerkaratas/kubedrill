# Who has access to the vault?

The security team requires that Pod `vault` in Namespace `np-vault` can only be reached by Pods which are **both**:

- labelled `role=auditor`, **and**
- running in a Namespace labelled `env=ops`

A colleague wrote the NetworkPolicy `vault-access` for this, but during a review far more Pods turned out to have access.

1. Find out why
2. Fix the existing NetworkPolicy `vault-access`. Do not create additional policies and do not change any labels

<details>
<summary>Hint 1</summary>

Count the items in the `from` list.

</details>

<details>
<summary>Hint 2</summary>

Two items in `from` are combined with OR. A `namespaceSelector` and a `podSelector` in the **same** item are combined with AND.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: vault-access
  namespace: np-vault
spec:
  podSelector:
    matchLabels:
      app: vault
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels:
              env: ops
          podSelector:
            matchLabels:
              role: auditor
EOF
```

The only difference is the `-` in front of `podSelector`. With it, the policy allowed every Pod from `np-ops` plus every `role=auditor` Pod from `np-vault`.

</details>
