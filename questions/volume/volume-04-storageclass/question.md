# Dynamic provisioning

1. Create a StorageClass named `local-retain` with provisioner `rancher.io/local-path`, reclaim policy `Retain` and volume binding mode `WaitForFirstConsumer`. Do not make it the default
2. In Namespace `vol-reports`, create a PVC named `reports-data` requesting `100Mi`, `ReadWriteOnce`, from that StorageClass
3. Create a Pod named `reports` there, image `busybox:1.36`, command `sleep 1d`, which mounts the claim at `/reports`

<details>
<summary>Hint 1</summary>

Compare with the StorageClass which already exists: `kubectl get storageclass standard -o yaml`

</details>

<details>
<summary>Hint 2</summary>

No PV has to be created. The provisioner creates one once the Pod which uses the claim is scheduled.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: local-retain
provisioner: rancher.io/local-path
reclaimPolicy: Retain
volumeBindingMode: WaitForFirstConsumer
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: reports-data
  namespace: vol-reports
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: local-retain
  resources:
    requests:
      storage: 100Mi
---
apiVersion: v1
kind: Pod
metadata:
  name: reports
  namespace: vol-reports
spec:
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: reports-data
  containers:
    - name: app
      image: busybox:1.36
      command: ["sleep", "1d"]
      volumeMounts:
        - name: data
          mountPath: /reports
EOF
kubectl -n vol-reports wait --for=condition=Ready pod/reports --timeout=110s
```

Fields like `provisioner` and `reclaimPolicy` sit at the top level of a StorageClass. It has no `spec`.

</details>
