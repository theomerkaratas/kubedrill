# Reattach a retained volume

The database Deployment in Namespace `d-data` was deleted by accident. Its data is still on PersistentVolume `d-orders-pv`, which has reclaim policy `Retain` and is `Available`. There are other volumes of the same size; only this one is right.

1. Create PVC `orders-data` in Namespace `d-data` which binds to **that** volume
2. Create Deployment `orders-db` (`nginx:1.27-alpine`, 1 replica) mounting the claim at `/var/lib/orders`

<details>
<summary>Hint</summary>

`spec.volumeName` pins a claim to a volume. Class, access mode and size must fit the volume.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: orders-data, namespace: d-data}
spec:
  storageClassName: d-manual
  volumeName: d-orders-pv
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 256Mi}}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: orders-db, namespace: d-data}
spec:
  replicas: 1
  selector: {matchLabels: {app: orders-db}}
  template:
    metadata: {labels: {app: orders-db}}
    spec:
      containers:
        - name: db
          image: nginx:1.27-alpine
          volumeMounts: [{name: data, mountPath: /var/lib/orders}]
      volumes:
        - name: data
          persistentVolumeClaim: {claimName: orders-data}
EOF
kubectl -n d-data rollout status deployment orders-db --timeout=120s
```

</details>
