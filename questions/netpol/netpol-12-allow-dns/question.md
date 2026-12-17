# Allow DNS and nothing else

Create a NetworkPolicy `dns-only` in Namespace `np12` for all Pods, which allows outgoing traffic **only to port 53**, on both UDP and TCP.

<details>
<summary>Hint 1</summary>

One egress rule with two entries under `ports` and no `to`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: dns-only, namespace: np12}
spec:
  podSelector: {}
  policyTypes: [Egress]
  egress:
    - ports:
        - {protocol: UDP, port: 53}
        - {protocol: TCP, port: 53}
EOF
```

A rule with `ports` but no `to` means: these ports, to any destination.

</details>
