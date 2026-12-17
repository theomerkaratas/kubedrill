# Split traffic between two versions

Namespace `e-pay` has Services `pay-v1` and `pay-v2` (port 80) and a Gateway `pay-gw`. No controller runs, the objects are checked.

Create HTTPRoute `pay` attached to the Gateway, for host `pay.e.test`, which sends **90%** of the requests to `pay-v1` and **10%** to `pay-v2`.

<details>
<summary>Hint</summary>

Two entries in `backendRefs` of one rule, each with a `weight`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: pay, namespace: e-pay}
spec:
  parentRefs: [{name: pay-gw}]
  hostnames: [pay.e.test]
  rules:
    - backendRefs:
        - {name: pay-v1, port: 80, weight: 90}
        - {name: pay-v2, port: 80, weight: 10}
EOF
```

</details>
