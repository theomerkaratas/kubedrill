# Drill: Create a custom resource (1/5)

In Namespace `drcrd21` create a `Backup` (apiVersion `drcrd21.drill.io/v1`) named `nightly` with `spec.owner` set to `ops`. The CRD already exists.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: drcrd21.drill.io/v1
kind: Backup
metadata: {name: nightly, namespace: drcrd21}
spec: {owner: ops}
EOF
```

Try the next repetition without looking at the solution.

</details>
