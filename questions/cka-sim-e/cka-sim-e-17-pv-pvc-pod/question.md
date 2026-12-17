# Volume, claim and Pod

1. Create PersistentVolume `e-reports-pv`: `512Mi`, `ReadWriteOnce`, StorageClass name `e-manual`, hostPath `/srv/e-reports`
2. Create PVC `reports` in Namespace `e-reports` requesting `512Mi` from it
3. Create Pod `writer` in that Namespace with image `busybox:1.36` which mounts the claim at `/out`, writes the text `ready` into `/out/status` and then keeps running

<details>
<summary>Hint</summary>

PV, then PVC with the same class name, then a Pod with `persistentVolumeClaim.claimName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolume
metadata: {name: e-reports-pv}
spec:
  capacity: {storage: 512Mi}
  accessModes: [ReadWriteOnce]
  storageClassName: e-manual
  hostPath: {path: /srv/e-reports}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: reports, namespace: e-reports}
spec:
  storageClassName: e-manual
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 512Mi}}
---
apiVersion: v1
kind: Pod
metadata: {name: writer, namespace: e-reports}
spec:
  terminationGracePeriodSeconds: 2
  containers:
    - name: writer
      image: busybox:1.36
      command: [sh, -c, 'echo ready > /out/status; sleep infinity']
      volumeMounts: [{name: out, mountPath: /out}]
  volumes:
    - name: out
      persistentVolumeClaim: {claimName: reports}
EOF
kubectl -n e-reports wait --for=condition=Ready pod/writer --timeout=120s
```

</details>
