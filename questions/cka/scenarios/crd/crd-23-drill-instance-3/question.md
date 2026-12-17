# Drill: Create a custom resource (3/5)

In Namespace `drcrd23` create a `Report` (apiVersion `drcrd23.drill.io/v1`) named `weekly` with `spec.owner` set to `finance`. The CRD already exists.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: drcrd23.drill.io/v1
kind: Report
metadata: {name: weekly, namespace: drcrd23}
spec: {owner: finance}
EOF
```

Try the next repetition without looking at the solution.

</details>
