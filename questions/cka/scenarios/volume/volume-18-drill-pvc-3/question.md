# Drill: Create a PersistentVolumeClaim (3/5)

In Namespace `drvoe18` create a PersistentVolumeClaim `archive` requesting `2Gi` with access mode `ReadOnlyMany`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: archive, namespace: drvoe18}
spec:
  accessModes: [ReadOnlyMany]
  resources:
    requests: {storage: 2Gi}
EOF
```

Try the next repetition without looking at the solution.

</details>
