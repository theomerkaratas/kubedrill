# Outgoing traffic to one Namespace only

Namespace `np30` contains Pods `client` and `local`. Namespace `np30-data` contains Pod `store`.

The Pods in `np30` must be able to open connections **only to Pods in Namespace `np30-data`**. The check sends real traffic.

<details>
<summary>Hint 1</summary>

Select all Pods, `policyTypes: [Egress]`, one `namespaceSelector`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: to-data, namespace: np30}
spec:
  podSelector: {}
  policyTypes: [Egress]
  egress:
    - to:
        - namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: np30-data}}
EOF
```

`local` is in the same Namespace and is still blocked: the own Namespace gets no special treatment.

</details>
