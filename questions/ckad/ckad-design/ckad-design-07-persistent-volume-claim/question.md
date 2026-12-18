# Keep data beyond a Pod

In Namespace `ckad-persistent-volume-claim`:

1. Create a PersistentVolumeClaim `data` for `200Mi` with access mode `ReadWriteOnce`. Use the default StorageClass.
2. Create a Pod `writer` (`busybox:1.36`, `restartPolicy: Never`) that mounts the claim at `/data` and runs `sh -c 'echo persisted > /data/note.txt'`. Wait until it has finished, then delete it.
3. Create a Pod `reader` (`busybox:1.36`, `restartPolicy: Never`) that mounts the same claim at `/data` and prints `/data/note.txt` with `cat`.

<details>
<summary>Hint 1</summary>

The claim stays `Pending` until the first Pod that uses it is scheduled.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: data
  namespace: ckad-persistent-volume-claim
spec:
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 200Mi
---
apiVersion: v1
kind: Pod
metadata:
  name: writer
  namespace: ckad-persistent-volume-claim
spec:
  restartPolicy: Never
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: data
  containers:
    - name: writer
      image: busybox:1.36
      command: ["sh", "-c", "echo persisted > /data/note.txt"]
      volumeMounts:
        - name: data
          mountPath: /data
EOF
kubectl -n ckad-persistent-volume-claim wait --for=jsonpath='{.status.phase}'=Succeeded pod/writer --timeout=180s
kubectl -n ckad-persistent-volume-claim delete pod writer
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: reader
  namespace: ckad-persistent-volume-claim
spec:
  restartPolicy: Never
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: data
  containers:
    - name: reader
      image: busybox:1.36
      command: ["cat", "/data/note.txt"]
      volumeMounts:
        - name: data
          mountPath: /data
EOF
```

</details>
