# Drill: Create a custom resource (4/5)

In Namespace `drcrd24` create a `Queue` (apiVersion `drcrd24.drill.io/v1`) named `emails` with `spec.owner` set to `growth`. The CRD already exists.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: drcrd24.drill.io/v1
kind: Queue
metadata: {name: emails, namespace: drcrd24}
spec: {owner: growth}
EOF
```

Try the next repetition without looking at the solution.

</details>
