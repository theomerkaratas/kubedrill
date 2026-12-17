# StorageClass, local volume and claim

1. Create StorageClass `i-citrus-local` with provisioner `kubernetes.io/no-provisioner` and volume binding mode `WaitForFirstConsumer`
2. Create PersistentVolume `i-citrus-pv`: capacity `180Mi`, `ReadWriteOnce`, reclaim policy `Retain`, that StorageClass, **local** path `/var/tmp/citrus-data`, with node affinity for node `cka-control-plane`
3. In Namespace `i-citrus`, create PersistentVolumeClaim `citrus-claim`: `ReadWriteOnce`, that StorageClass, request `140Mi`, for volume `i-citrus-pv`

<details>
<summary>Hint</summary>

Search "local volume" in the docs. A `local` volume requires `nodeAffinity`. The claim names the volume with `volumeName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata: {name: i-citrus-local}
provisioner: kubernetes.io/no-provisioner
volumeBindingMode: WaitForFirstConsumer
---
apiVersion: v1
kind: PersistentVolume
metadata: {name: i-citrus-pv}
spec:
  capacity: {storage: 180Mi}
  accessModes: [ReadWriteOnce]
  persistentVolumeReclaimPolicy: Retain
  storageClassName: i-citrus-local
  local: {path: /var/tmp/citrus-data}
  nodeAffinity:
    required:
      nodeSelectorTerms:
        - matchExpressions:
            - {key: kubernetes.io/hostname, operator: In, values: [cka-control-plane]}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: citrus-claim, namespace: i-citrus}
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: i-citrus-local
  volumeName: i-citrus-pv
  resources: {requests: {storage: 140Mi}}
EOF
```

</details>
