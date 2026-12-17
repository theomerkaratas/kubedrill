# A claim that will not bind

PersistentVolumeClaim `media-pvc` in Namespace `f-media` should bind to the available PersistentVolume `f-media-pv`, but it stays `Pending`.

Find out why and fix it. **Do not modify the PersistentVolume.**

<details>
<summary>Hint</summary>

Compare size, access mode and class of the two. There is more than one difference. Most fields of a claim are immutable.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n f-media delete pvc media-pvc
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: media-pvc, namespace: f-media}
spec:
  storageClassName: f-manual
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 300Mi}}
EOF
```

</details>
