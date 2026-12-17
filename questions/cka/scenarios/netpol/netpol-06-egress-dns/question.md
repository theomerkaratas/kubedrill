# Keep the worker on a leash

Pod `worker` in Namespace `np-jobs` runs untrusted jobs. Create a NetworkPolicy named `worker-egress` so that Pods labelled `app=worker` can **only** make these outgoing connections:

1. To Pods labelled `app=cache` on TCP port `6379`
2. DNS lookups: port `53`, UDP and TCP

Other Pods in the Namespace must not be restricted.

<details>
<summary>Hint 1</summary>

You need `policyTypes: [Egress]` and two separate rules: one for the cache, one for DNS.

</details>

<details>
<summary>Hint 2</summary>

An egress rule with only `ports` and no `to` allows those ports to any destination.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: worker-egress
  namespace: np-jobs
spec:
  podSelector:
    matchLabels:
      app: worker
  policyTypes: [Egress]
  egress:
    - to:
        - podSelector:
            matchLabels:
              app: cache
      ports:
        - protocol: TCP
          port: 6379
    - ports:
        - protocol: UDP
          port: 53
        - protocol: TCP
          port: 53
EOF
```

Forgetting DNS is the classic mistake with egress policies: everything which connects by name stops working. You can narrow the DNS rule further with a `to` selecting `kube-system`.

</details>
