# Only the office network

Create NetworkPolicy `office-only` in `netpol-53`: Pods labelled `app=sync` may send traffic only to `172.31.40.0/24`. Only the object is checked.

<details>
<summary>Hint</summary>

`policyTypes: [Egress]` and `egress[].to[].ipBlock.cidr`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: office-only, namespace: netpol-53}
spec:
  podSelector: {matchLabels: {app: sync}}
  policyTypes: [Egress]
  egress:
    - to: [{ipBlock: {cidr: 172.31.40.0/24}}]
YAML
```

</details>
