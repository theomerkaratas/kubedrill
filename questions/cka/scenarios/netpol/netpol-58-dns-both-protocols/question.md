# Egress with DNS

Create NetworkPolicy `dns-only` in `netpol-58`: all Pods of the Namespace may send traffic only to port `53`, over UDP **and** TCP. Only the object is checked.

<details>
<summary>Hint</summary>

Two entries under `ports`, each with a `protocol`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: dns-only, namespace: netpol-58}
spec:
  podSelector: {}
  policyTypes: [Egress]
  egress:
    - ports: [{protocol: UDP, port: 53}, {protocol: TCP, port: 53}]
YAML
```

</details>
