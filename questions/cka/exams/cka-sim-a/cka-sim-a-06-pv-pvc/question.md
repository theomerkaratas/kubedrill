# PersistentVolume, claim and Deployment

1. Create a PersistentVolume `atlas-data-pv`: capacity `3Gi`, accessMode `ReadWriteOnce`, hostPath `/srv/atlas`, storageClassName `atlas-local`
2. Create a PersistentVolumeClaim `atlas-data-pvc` in Namespace `project-atlas-db`, requesting `3Gi` with the same access mode and class. It must bind to that PV
3. Create a Deployment `atlas-data` in Namespace `project-atlas-db` with image `nginx:1-alpine`, which mounts the volume at `/var/atlas`

<details>
<summary>Hint</summary>

The PV and PVC examples in the docs can be copied and adjusted.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolume
metadata: {name: atlas-data-pv}
spec:
  capacity: {storage: 3Gi}
  accessModes: [ReadWriteOnce]
  storageClassName: atlas-local
  hostPath: {path: /srv/atlas}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: atlas-data-pvc, namespace: project-atlas-db}
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: atlas-local
  resources:
    requests: {storage: 3Gi}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: atlas-data, namespace: project-atlas-db}
spec:
  selector:
    matchLabels: {app: atlas-data}
  template:
    metadata:
      labels: {app: atlas-data}
    spec:
      containers:
        - name: app
          image: nginx:1-alpine
          volumeMounts:
            - {name: data, mountPath: /var/atlas}
      volumes:
        - name: data
          persistentVolumeClaim: {claimName: atlas-data-pvc}
EOF
kubectl -n project-atlas-db rollout status deploy/atlas-data --timeout=180s
```

</details>
