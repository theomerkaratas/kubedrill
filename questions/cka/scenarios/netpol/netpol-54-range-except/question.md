# A range with a hole

Create NetworkPolicy `partners` in `netpol-54`: Pods labelled `app=api` accept traffic from `10.50.0.0/16`, **except** from `10.50.9.9`. Only the object is checked.

<details>
<summary>Hint</summary>

`ipBlock.except` is a list of CIDRs.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: partners, namespace: netpol-54}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from: [{ipBlock: {cidr: 10.50.0.0/16, except: [10.50.9.9/32]}}]
YAML
```

</details>
