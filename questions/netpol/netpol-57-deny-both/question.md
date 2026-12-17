# Quarantine a Pod

Pod `suspect` in `netpol-57` may be compromised. Without deleting it, give it the label `quarantine=true` and create NetworkPolicy `quarantine` which denies **all ingress and all egress** for Pods with that label. Only the objects are checked.

<details>
<summary>Hint</summary>

Both policy types, no rules.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n netpol-57 label pod suspect quarantine=true
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: quarantine, namespace: netpol-57}
spec:
  podSelector: {matchLabels: {quarantine: "true"}}
  policyTypes: [Ingress, Egress]
YAML
```

</details>
