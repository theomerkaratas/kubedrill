# Drill: Create a Gateway (2/5)

In Namespace `drgay37` create a Gateway `internal` with class `nginx` and one HTTP listener named `http` on port `8080`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: internal, namespace: drgay37}
spec:
  gatewayClassName: nginx
  listeners:
    - {name: http, protocol: HTTP, port: 8080}
EOF
```

Try the next repetition without looking at the solution.

</details>
