# Drill: Create an HTTPRoute (3/5)

In Namespace `drgay43` create an HTTPRoute `docs` attached to Gateway `main`, sending path prefix `/docs` to Service `docs-svc` on port 80.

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
metadata: {name: docs, namespace: drgay43}
spec:
  parentRefs: [{name: main}]
  rules:
    - matches: [{path: {type: PathPrefix, value: /docs}}]
      backendRefs: [{name: docs-svc, port: 80}]
EOF
```

Try the next repetition without looking at the solution.

</details>
