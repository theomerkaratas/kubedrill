# Allow a network, except one part of it

Create a NetworkPolicy `office` in Namespace `np13` for Pods with `app=intranet`. Allow incoming traffic from `192.168.0.0/16`, **except** from `192.168.66.0/24`.

<details>
<summary>Hint 1</summary>

`except` is a list inside `ipBlock`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: office, namespace: np13}
spec:
  podSelector:
    matchLabels: {app: intranet}
  policyTypes: [Ingress]
  ingress:
    - from:
        - ipBlock:
            cidr: 192.168.0.0/16
            except: [192.168.66.0/24]
EOF
```

An `except` range must lie inside the `cidr`, or the API server rejects the policy.

</details>
