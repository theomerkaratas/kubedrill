# Bring the data back

Someone deleted the claim of the company wiki. The data is still on PersistentVolume `wiki-pv`, which is now in phase `Released`.

1. Make `wiki-pv` available again, **without deleting it**
2. Create a PVC named `wiki-data` in Namespace `vol-wiki` which binds to `wiki-pv`
3. Create a Pod named `wiki` there, image `busybox:1.36`, command `sleep 1d`, which mounts the claim at `/data`

The Pod must be able to read the existing file `/data/pages.txt`.

<details>
<summary>Hint 1</summary>

A Released PV still remembers the claim it used to belong to. Look at `spec.claimRef`.

</details>

<details>
<summary>Hint 2</summary>

Remove `spec.claimRef` and the PV becomes `Available`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch pv wiki-pv --type=json -p '[{"op": "remove", "path": "/spec/claimRef"}]'
kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: wiki-data
  namespace: vol-wiki
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: wiki
  volumeName: wiki-pv
  resources:
    requests:
      storage: 1Gi
---
apiVersion: v1
kind: Pod
metadata:
  name: wiki
  namespace: vol-wiki
spec:
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: wiki-data
  containers:
    - name: app
      image: busybox:1.36
      command: ["sleep", "1d"]
      volumeMounts:
        - name: data
          mountPath: /data
EOF
kubectl -n vol-wiki wait --for=condition=Ready pod/wiki --timeout=110s
```

A Released volume is never bound automatically, so that the next user cannot read the previous one's data by accident. An admin has to clear `claimRef`.

</details>
