# Close the Namespace to outsiders

Pods `web` and `client` run in Namespace `np23`, Pod `outsider` runs in Namespace `np23-ext`.

Make the Pods in `np23` accept traffic **only from Pods in `np23`**. The check sends real traffic.

<details>
<summary>Hint 1</summary>

Select all Pods, allow from all Pods.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: same-ns, namespace: np23}
spec:
  podSelector: {}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector: {}
EOF
```

The same `{}` means "all Pods" in both places, but the second one is scoped to the Namespace.

</details>
