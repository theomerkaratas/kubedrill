# Close the database

Create NetworkPolicy `db-closed` in Namespace `netpol-51` which denies all incoming traffic to Pods labelled `app=db`, and affects no other Pods. Only the object is checked.

<details>
<summary>Hint</summary>

`podSelector` plus `policyTypes: [Ingress]`, no `ingress:` section.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: db-closed, namespace: netpol-51}
spec:
  podSelector: {matchLabels: {app: db}}
  policyTypes: [Ingress]
YAML
```

</details>
