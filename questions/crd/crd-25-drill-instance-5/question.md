# Drill: Create a custom resource (5/5)

In Namespace `drcrd25` create a `Ticket` (apiVersion `drcrd25.drill.io/v1`) named `outage` with `spec.owner` set to `sre`. The CRD already exists.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: drcrd25.drill.io/v1
kind: Ticket
metadata: {name: outage, namespace: drcrd25}
spec: {owner: sre}
EOF
```

Try the next repetition without looking at the solution.

</details>
