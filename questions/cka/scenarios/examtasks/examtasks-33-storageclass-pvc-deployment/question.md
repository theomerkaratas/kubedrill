# StorageClass, claim and Deployment

1. Create StorageClass `local-retain` with provisioner `rancher.io/local-path`, reclaim policy `Retain` and binding mode `WaitForFirstConsumer`. It must **not** be the default class
2. In Namespace `team-aquila`, create PVC `uploads` for 128Mi, `ReadWriteOnce`, from that class
3. Create Deployment `uploader` (`nginx:1.27-alpine`, 1 replica) in that Namespace, mounting the claim at `/var/uploads`

<details>
<summary>Hint</summary>

The claim will only bind once the Deployment exists.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata: {name: local-retain}
provisioner: rancher.io/local-path
reclaimPolicy: Retain
volumeBindingMode: WaitForFirstConsumer
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: uploads, namespace: team-aquila}
spec:
  storageClassName: local-retain
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 128Mi}}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: uploader, namespace: team-aquila}
spec:
  replicas: 1
  selector: {matchLabels: {app: uploader}}
  template:
    metadata: {labels: {app: uploader}}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
          volumeMounts: [{name: uploads, mountPath: /var/uploads}]
      volumes:
        - name: uploads
          persistentVolumeClaim: {claimName: uploads}
EOF
kubectl -n team-aquila rollout status deployment uploader --timeout=240s
```

</details>
