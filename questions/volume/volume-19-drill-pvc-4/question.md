# Drill: Create a PersistentVolumeClaim (4/5)

In Namespace `drvoe19` create a PersistentVolumeClaim `cache` requesting `512Mi` with access mode `ReadWriteOnce`.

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
metadata: {name: cache, namespace: drvoe19}
spec:
  accessModes: [ReadWriteOnce]
  resources:
    requests: {storage: 512Mi}
EOF
```

Try the next repetition without looking at the solution.

</details>
