# Drill: Create an HTTPRoute (1/5)

In Namespace `drgay41` create an HTTPRoute `shop` attached to Gateway `main`, sending path prefix `/shop` to Service `shop-svc` on port 80.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: shop, namespace: drgay41}
spec:
  parentRefs: [{name: main}]
  rules:
    - matches: [{path: {type: PathPrefix, value: /shop}}]
      backendRefs: [{name: shop-svc, port: 80}]
EOF
```

Try the next repetition without looking at the solution.

</details>
