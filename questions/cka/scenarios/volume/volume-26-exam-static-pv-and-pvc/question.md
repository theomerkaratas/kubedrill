# Static PV and PVC

Create a PersistentVolume `vx-archive-pv` (2Gi, `ReadWriteOnce`, hostPath `/srv/vx-archive`, no storageClassName) and a PersistentVolumeClaim `archive` in Namespace `vx-archive` for `2Gi` which binds to **that** PV.

<details>
<summary>Hint</summary>

Set `storageClassName: ""` on the claim, otherwise the default StorageClass takes over.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolume
metadata: {name: vx-archive-pv}
spec:
  capacity: {storage: 2Gi}
  accessModes: [ReadWriteOnce]
  hostPath: {path: /srv/vx-archive}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: archive, namespace: vx-archive}
spec:
  storageClassName: ""
  volumeName: vx-archive-pv
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 2Gi}}
EOF
```

</details>
