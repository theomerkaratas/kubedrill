# Drill: Create a PersistentVolumeClaim (1/5)

In Namespace `drvoe16` create a PersistentVolumeClaim `data` requesting `1Gi` with access mode `ReadWriteOnce`.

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
metadata: {name: data, namespace: drvoe16}
spec:
  accessModes: [ReadWriteOnce]
  resources:
    requests: {storage: 1Gi}
EOF
```

Try the next repetition without looking at the solution.

</details>
