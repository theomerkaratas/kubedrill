# A canary release with weights

Create an HTTPRoute `release` in Namespace `gw29`, attached to Gateway `web`, which sends `90`% of the traffic to Service `web-v1` and `10`% to Service `web-v2`, both on port `80`.

<details>
<summary>Hint 1</summary>

One rule with two `backendRefs`.

</details>

<details>
<summary>Hint 2</summary>

Each backendRef gets a `weight`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: release, namespace: gw29}
spec:
  parentRefs: [{name: web}]
  rules:
    - backendRefs:
        - {name: web-v1, port: 80, weight: 90}
        - {name: web-v2, port: 80, weight: 10}
EOF
```

To finish the rollout you would change the weights to 0 and 100.

</details>
