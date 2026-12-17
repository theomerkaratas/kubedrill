# Everything from monitoring

Create NetworkPolicy `scrape` in `netpol-55`: every Pod in `netpol-55` accepts TCP `9100` from all Pods of Namespace `observability`. Only the object is checked.

<details>
<summary>Hint</summary>

`namespaceSelector` without a `podSelector`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: scrape, namespace: netpol-55}
spec:
  podSelector: {}
  policyTypes: [Ingress]
  ingress:
    - from: [{namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: observability}}}]
      ports: [{port: 9100}]
YAML
```

</details>
