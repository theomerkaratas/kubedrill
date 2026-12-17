# Let the frontend in

Namespace `np-shop` denies all incoming traffic with the NetworkPolicy `default-deny-ingress`. As a result the `frontend` Pod can no longer talk to the `backend` Pod.

1. Create a NetworkPolicy named `allow-frontend` which allows Pods labelled `app=frontend` to reach Pods labelled `app=backend` on TCP port `80`
2. No other traffic may be allowed
3. Do not change or delete `default-deny-ingress`

<details>
<summary>Hint 1</summary>

NetworkPolicies are additive. You do not edit the deny policy, you add a second policy which allows something.

</details>

<details>
<summary>Hint 2</summary>

`spec.podSelector` selects the Pods being protected (the backend). `spec.ingress[].from[].podSelector` selects who may connect (the frontend).

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend
  namespace: np-shop
spec:
  podSelector:
    matchLabels:
      app: backend
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector:
            matchLabels:
              app: frontend
      ports:
        - protocol: TCP
          port: 80
EOF
```

A Pod is allowed a connection if **any** policy selecting it allows it.

</details>
