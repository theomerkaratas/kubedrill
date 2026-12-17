# Drill: Create an HTTPRoute (4/5)

In Namespace `drgay44` create an HTTPRoute `search` attached to Gateway `main`, sending path prefix `/search` to Service `search-svc` on port 80.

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
metadata: {name: search, namespace: drgay44}
spec:
  parentRefs: [{name: main}]
  rules:
    - matches: [{path: {type: PathPrefix, value: /search}}]
      backendRefs: [{name: search-svc, port: 80}]
EOF
```

Try the next repetition without looking at the solution.

</details>
