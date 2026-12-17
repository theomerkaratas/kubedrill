# PersistentVolume, claim and Deployment

1. Create a PersistentVolume `uploads-pv`: capacity `512Mi`, accessMode `ReadWriteOnce`, hostPath `/data/uploads`, storageClassName `uploads-local`
2. Create a PersistentVolumeClaim `uploads-pvc` in Namespace `project-echo-db`, requesting `512Mi` with the same access mode and class. It must bind to that PV
3. Create a Deployment `uploads` in Namespace `project-echo-db` with image `nginx:1-alpine`, which mounts the volume at `/srv/uploads`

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
metadata: {name: uploads-pv}
spec:
  capacity: {storage: 512Mi}
  accessModes: [ReadWriteOnce]
  storageClassName: uploads-local
  hostPath: {path: /data/uploads}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: uploads-pvc, namespace: project-echo-db}
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: uploads-local
  resources:
    requests: {storage: 512Mi}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: uploads, namespace: project-echo-db}
spec:
  selector:
    matchLabels: {app: uploads}
  template:
    metadata:
      labels: {app: uploads}
    spec:
      containers:
        - name: app
          image: nginx:1-alpine
          volumeMounts:
            - {name: data, mountPath: /srv/uploads}
      volumes:
        - name: data
          persistentVolumeClaim: {claimName: uploads-pvc}
EOF
kubectl -n project-echo-db rollout status deploy/uploads --timeout=180s
```

</details>
