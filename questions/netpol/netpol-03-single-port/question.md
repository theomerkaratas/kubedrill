# One port, one client

Pod `collector` in Namespace `np-metrics` serves its API on port `8080` and an admin interface on port `9090`. Right now both are open to everyone.

Create a NetworkPolicy named `collector-ingress` so that:

1. Pods labelled `app=dashboard` can reach `collector` on TCP port `8080`
2. All other incoming traffic to `collector` is denied, including port `9090`
3. The other Pods in the Namespace are not restricted

<details>
<summary>Hint 1</summary>

Select only the collector in `spec.podSelector`, otherwise you restrict the whole Namespace.

</details>

<details>
<summary>Hint 2</summary>

`ports` belongs to the same list item as `from`. A rule without `ports` allows every port.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: collector-ingress
  namespace: np-metrics
spec:
  podSelector:
    matchLabels:
      app: collector
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector:
            matchLabels:
              app: dashboard
      ports:
        - protocol: TCP
          port: 8080
EOF
```

As soon as one Ingress policy selects a Pod, everything not explicitly allowed to that Pod is denied. Pods no policy selects stay open.

</details>
