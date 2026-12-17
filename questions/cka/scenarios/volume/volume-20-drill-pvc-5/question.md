# Drill: Create a PersistentVolumeClaim (5/5)

In Namespace `drvoe20` create a PersistentVolumeClaim `uploads` requesting `3Gi` with access mode `ReadWriteMany`.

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
metadata: {name: uploads, namespace: drvoe20}
spec:
  accessModes: [ReadWriteMany]
  resources:
    requests: {storage: 3Gi}
EOF
```

Try the next repetition without looking at the solution.

</details>
