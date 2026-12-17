# Claim a volume that already exists

PersistentVolume `archive-pv` was prepared by the storage team. Create a PersistentVolumeClaim named `archive-data` in Namespace `archive` which binds to exactly that volume.

**Constraints**
- Do **not** modify or recreate PersistentVolume `archive-pv`

<details>
<summary>Hint</summary>

`kubectl get pv archive-pv -o yaml`. Mind the storage class: leaving it out gives you the default one.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: archive-data
  namespace: archive
spec:
  storageClassName: cold
  volumeName: archive-pv
  accessModes: [ReadWriteOnce]
  resources:
    requests:
      storage: 2Gi
EOF
```

</details>
