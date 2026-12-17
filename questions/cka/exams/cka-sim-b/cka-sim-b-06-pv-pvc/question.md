# PersistentVolume, claim and Deployment

1. Create a PersistentVolume `reports-pv`: capacity `1Gi`, accessMode `ReadWriteOnce`, hostPath `/opt/reports`, storageClassName `reports-local`
2. Create a PersistentVolumeClaim `reports-pvc` in Namespace `project-nova-db`, requesting `1Gi` with the same access mode and class. It must bind to that PV
3. Create a Deployment `reports` in Namespace `project-nova-db` with image `httpd:2-alpine`, which mounts the volume at `/usr/share/reports`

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
metadata: {name: reports-pv}
spec:
  capacity: {storage: 1Gi}
  accessModes: [ReadWriteOnce]
  storageClassName: reports-local
  hostPath: {path: /opt/reports}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: reports-pvc, namespace: project-nova-db}
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: reports-local
  resources:
    requests: {storage: 1Gi}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: reports, namespace: project-nova-db}
spec:
  selector:
    matchLabels: {app: reports}
  template:
    metadata:
      labels: {app: reports}
    spec:
      containers:
        - name: app
          image: httpd:2-alpine
          volumeMounts:
            - {name: data, mountPath: /usr/share/reports}
      volumes:
        - name: data
          persistentVolumeClaim: {claimName: reports-pvc}
EOF
kubectl -n project-nova-db rollout status deploy/reports --timeout=180s
```

</details>
