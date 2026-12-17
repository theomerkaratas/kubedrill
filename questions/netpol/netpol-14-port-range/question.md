# Allow a range of ports

Create a NetworkPolicy `range` in Namespace `np14` for Pods with `app=worker`, allowing incoming TCP traffic on ports `9000` to `9050`.

<details>
<summary>Hint 1</summary>

`endPort` sits next to `port`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: range, namespace: np14}
spec:
  podSelector:
    matchLabels: {app: worker}
  policyTypes: [Ingress]
  ingress:
    - ports:
        - {protocol: TCP, port: 9000, endPort: 9050}
EOF
```

`endPort` only works with a numeric `port`, not a named one.

</details>
