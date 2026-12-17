# Deny all ingress in a Namespace

Create NetworkPolicy `lockdown` in Namespace `npx-vault` which denies **all incoming** traffic to **all** Pods of the Namespace. Outgoing traffic must stay unrestricted.

<details>
<summary>Hint</summary>

An empty `podSelector` selects everything. Mind `policyTypes`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: lockdown, namespace: npx-vault}
spec:
  podSelector: {}
  policyTypes: [Ingress]
EOF
```

</details>
