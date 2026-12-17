# A claim for an existing volume

PersistentVolume `i-pear-pv` already exists. Create PersistentVolumeClaim `pear-claim` in Namespace `i-pear` which requests `55Mi` with access mode `ReadWriteOnce` and StorageClass `i-manual`, and binds to that volume.

<details>
<summary>Hint</summary>

Matching class, access mode and size is enough. `volumeName` makes it explicit.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: pear-claim, namespace: i-pear}
spec:
  storageClassName: i-manual
  volumeName: i-pear-pv
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 55Mi}}
EOF
```

</details>
