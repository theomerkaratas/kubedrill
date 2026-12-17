# Drill: Create a Gateway (4/5)

In Namespace `drgay39` create a Gateway `staging` with class `nginx` and one HTTP listener named `http` on port `8888`.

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
metadata: {name: staging, namespace: drgay39}
spec:
  gatewayClassName: nginx
  listeners:
    - {name: http, protocol: HTTP, port: 8888}
EOF
```

Try the next repetition without looking at the solution.

</details>
