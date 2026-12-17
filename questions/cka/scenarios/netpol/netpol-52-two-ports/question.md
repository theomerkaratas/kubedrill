# One source, two ports

Create NetworkPolicy `web-ports` in `netpol-52`: Pods labelled `app=web` accept traffic from Pods labelled `app=proxy` on TCP `80` and TCP `443`. Only the object is checked.

<details>
<summary>Hint</summary>

One rule, one `from`, two entries under `ports`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: web-ports, namespace: netpol-52}
spec:
  podSelector: {matchLabels: {app: web}}
  policyTypes: [Ingress]
  ingress:
    - from: [{podSelector: {matchLabels: {app: proxy}}}]
      ports: [{port: 80}, {port: 443}]
YAML
```

</details>
