# Allow one Namespace by its name

Create a NetworkPolicy `from-system` in Namespace `np15` for all Pods, allowing incoming traffic **only from Namespace `kube-system`**. Do not add labels to any Namespace.

<details>
<summary>Hint 1</summary>

Match on `kubernetes.io/metadata.name`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: from-system, namespace: np15}
spec:
  podSelector: {}
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels: {kubernetes.io/metadata.name: kube-system}
EOF
```

This works on any cluster, without asking anyone to label a Namespace first.

</details>
