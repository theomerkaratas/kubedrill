# Drill: Create an HTTPRoute (5/5)

In Namespace `drgay45` create an HTTPRoute `status` attached to Gateway `main`, sending path prefix `/status` to Service `status-svc` on port 80.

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
metadata: {name: status, namespace: drgay45}
spec:
  parentRefs: [{name: main}]
  rules:
    - matches: [{path: {type: PathPrefix, value: /status}}]
      backendRefs: [{name: status-svc, port: 80}]
EOF
```

Try the next repetition without looking at the solution.

</details>
