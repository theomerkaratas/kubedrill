# Drill: Create an HTTPRoute (2/5)

In Namespace `drgay42` create an HTTPRoute `blog` attached to Gateway `main`, sending path prefix `/blog` to Service `blog-svc` on port 80.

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
metadata: {name: blog, namespace: drgay42}
spec:
  parentRefs: [{name: main}]
  rules:
    - matches: [{path: {type: PathPrefix, value: /blog}}]
      backendRefs: [{name: blog-svc, port: 80}]
EOF
```

Try the next repetition without looking at the solution.

</details>
