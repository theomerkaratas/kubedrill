# Add a claim and a read-only sidecar

A Deployment manifest is in `/course/sim-j/11/olive-app.yaml`. Before deploying it:

1. Add PersistentVolumeClaim `olive-claim` to the file: `100Mi`, `ReadWriteOnce`, StorageClass `j-olive`, for the existing volume `j-olive-pv`
2. Make the existing volume `app-data` of the Deployment use that claim
3. Add a co-located container `reader` with image `busybox:1.36` that keeps running, and mount `app-data` in it at `/usr/src`, **read-only** (leave the mount of the `app` container unchanged)
4. Deploy the file into Namespace `j-olive` and make sure the Pod is running

<details>
<summary>Hint</summary>

`readOnly: true` belongs to the `volumeMounts` entry.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sim-j/11/olive-app.yaml
cat > $f <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: olive-claim, namespace: j-olive}
spec:
  storageClassName: j-olive
  volumeName: j-olive-pv
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 100Mi}}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: olive-app, namespace: j-olive}
spec:
  replicas: 1
  selector: {matchLabels: {app: olive-app}}
  template:
    metadata: {labels: {app: olive-app}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: app
          image: nginx:1.27-alpine
          volumeMounts: [{name: app-data, mountPath: /data}]
        - name: reader
          image: busybox:1.36
          command: [sleep, infinity]
          volumeMounts: [{name: app-data, mountPath: /usr/src, readOnly: true}]
      volumes:
        - name: app-data
          persistentVolumeClaim: {claimName: olive-claim}
EOF
kubectl apply -f $f
kubectl -n j-olive rollout status deployment olive-app --timeout=180s
```

</details>
