# Drill: Create a custom resource (2/5)

In Namespace `drcrd22` create a `Website` (apiVersion `drcrd22.drill.io/v1`) named `blog` with `spec.owner` set to `web`. The CRD already exists.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: drcrd22.drill.io/v1
kind: Website
metadata: {name: blog, namespace: drcrd22}
spec: {owner: web}
EOF
```

Try the next repetition without looking at the solution.

</details>
