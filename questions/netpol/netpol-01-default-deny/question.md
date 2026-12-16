# Close the door

Every Pod in Namespace `np-bank` currently accepts connections from anywhere in the cluster.

1. Create a NetworkPolicy named `deny-ingress` in Namespace `np-bank` which denies **all incoming** traffic to **all Pods** in that Namespace
2. **Outgoing** traffic from the Pods must not be restricted

<details>
<summary>Hint 1</summary>

An empty `podSelector` selects every Pod in the Namespace.

</details>

<details>
<summary>Hint 2</summary>

A policy which lists `Ingress` in `policyTypes` and has no `ingress` rules allows nothing in. Leave `Egress` out of `policyTypes`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: deny-ingress
  namespace: np-bank
spec:
  podSelector: {}
  policyTypes:
    - Ingress
EOF
```

Adding `Egress` to `policyTypes` would also cut off all outgoing traffic, including DNS.

</details>
