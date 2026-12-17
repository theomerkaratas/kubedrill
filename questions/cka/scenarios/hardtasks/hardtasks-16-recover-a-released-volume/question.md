# Get the data back from a Released volume

Someone deleted PersistentVolumeClaim `invoices` in Namespace `hard-recover`. The data is still on PersistentVolume `invoices-pv`.

1. Create a new claim `invoices` in that Namespace which binds to `invoices-pv`
2. Start a Pod `auditor` (image `busybox:1.36`, command `sleep 1d`) which mounts it at `/data`. The file `/data/2026-11.csv` must be readable there

**Constraints**
- Do **not** delete or recreate PersistentVolume `invoices-pv`

<details>
<summary>Hint</summary>

`kubectl get pv invoices-pv -o yaml`, and look at `spec.claimRef`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch pv invoices-pv --type=json -p '[{"op":"remove","path":"/spec/claimRef"}]'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: invoices, namespace: hard-recover}
spec:
  storageClassName: retained
  volumeName: invoices-pv
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 128Mi}}
---
apiVersion: v1
kind: Pod
metadata: {name: auditor, namespace: hard-recover}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: main
      image: busybox:1.36
      command: [sleep, 1d]
      volumeMounts:
        - {name: data, mountPath: /data}
  volumes:
    - name: data
      persistentVolumeClaim: {claimName: invoices}
EOF
kubectl -n hard-recover wait --for=condition=Ready pod/auditor --timeout=180s
```

</details>
