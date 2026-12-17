# Give a Pod its claim

A Pod manifest is in `/course/sim-j/8/plum-pod.yaml`, and PersistentVolume `j-plum-pv` (StorageClass `j-plum`) exists already.

1. Create PersistentVolumeClaim `plum-claim` in Namespace `j-plum`, requesting `90Mi` from that volume, access mode `ReadWriteOnce`
2. Update the manifest so that Pod `plum-pod` mounts the claim at `/var/www/html`, and create the Pod

The claim must be bound and the Pod running.

<details>
<summary>Hint</summary>

A `volumes` entry with `persistentVolumeClaim.claimName`, and a `volumeMounts` entry in the container.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sim-j/8/plum-pod.yaml
cat > $f <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: plum-claim, namespace: j-plum}
spec:
  storageClassName: j-plum
  volumeName: j-plum-pv
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 90Mi}}
---
apiVersion: v1
kind: Pod
metadata: {name: plum-pod, namespace: j-plum}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: web
      image: nginx:1.27-alpine
      volumeMounts: [{name: data, mountPath: /var/www/html}]
  volumes:
    - name: data
      persistentVolumeClaim: {claimName: plum-claim}
EOF
kubectl apply -f $f
kubectl -n j-plum wait --for=condition=Ready pod/plum-pod --timeout=180s
```

</details>
