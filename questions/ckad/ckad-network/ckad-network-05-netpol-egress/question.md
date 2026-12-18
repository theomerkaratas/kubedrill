# Limit what an application may call

Namespace `ckad-netpol-egress` has the Pods `app` (label `app: app`), `db` (label `app: db`, port 5432) and `cache` (label `app: cache`, port 6379).

Create a NetworkPolicy `app-egress` in `ckad-netpol-egress` for the Pods with the label `app: app`. They may only connect to:

- Pods with the label `app: db`, on TCP port `5432`
- DNS: port `53`, UDP and TCP, to any destination

All other outgoing traffic of `app` is blocked.

<details>
<summary>Hint 1</summary>

A rule without `to` allows the given ports to every destination.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: app-egress
  namespace: ckad-netpol-egress
spec:
  podSelector:
    matchLabels:
      app: app
  policyTypes: ["Egress"]
  egress:
    - to:
        - podSelector:
            matchLabels:
              app: db
      ports:
        - protocol: TCP
          port: 5432
    - ports:
        - protocol: UDP
          port: 53
        - protocol: TCP
          port: 53
YAML
```

</details>
