# Drill: Create a Gateway (1/5)

In Namespace `drgay36` create a Gateway `public` with class `nginx` and one HTTP listener named `http` on port `80`.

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
metadata: {name: public, namespace: drgay36}
spec:
  gatewayClassName: nginx
  listeners:
    - {name: http, protocol: HTTP, port: 80}
EOF
```

Try the next repetition without looking at the solution.

</details>
