# Tier by tier

Namespace `np-tiers` runs three Pods, labelled `tier=web`, `tier=api` and `tier=db`. At the moment everyone can talk to everyone.

Create NetworkPolicies so that:

1. `api` accepts incoming traffic only from `web`, on TCP port `8080`
2. `db` accepts incoming traffic only from `api`, on TCP port `5432`
3. `web` keeps accepting traffic from anywhere

You choose the names of the policies. Only restrict incoming traffic.

<details>
<summary>Hint 1</summary>

This is one policy per protected tier: one selecting `api`, one selecting `db`.

</details>

<details>
<summary>Hint 2</summary>

A namespace-wide default-deny would also close `web`. You do not need one here.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: api-from-web
  namespace: np-tiers
spec:
  podSelector:
    matchLabels:
      tier: api
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector:
            matchLabels:
              tier: web
      ports:
        - protocol: TCP
          port: 8080
EOF

kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: db-from-api
  namespace: np-tiers
spec:
  podSelector:
    matchLabels:
      tier: db
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector:
            matchLabels:
              tier: api
      ports:
        - protocol: TCP
          port: 5432
EOF
```

Selecting a Pod with an Ingress policy makes it default-deny for incoming traffic, so no separate deny policy is needed.

</details>
