# Two containers, one directory

In Namespace `vol-logs`, create a Pod named `logger` with:

1. A volume named `logs` of type `emptyDir`
2. A container `writer`, image `busybox:1.36`, command `sleep 1d`, with the volume mounted at `/var/log/app`
3. A container `reader`, image `busybox:1.36`, command `sleep 1d`, with the same volume mounted at `/data`

A file written by `writer` must be readable by `reader`.

<details>
<summary>Hint 1</summary>

The volume is declared once under `spec.volumes` and mounted in each container with `volumeMounts`.

</details>

<details>
<summary>Hint 2</summary>

`emptyDir: {}` is enough. The mount path can differ per container, the volume `name` is what links them.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata:
  name: logger
  namespace: vol-logs
spec:
  volumes:
    - name: logs
      emptyDir: {}
  containers:
    - name: writer
      image: busybox:1.36
      command: ["sleep", "1d"]
      volumeMounts:
        - name: logs
          mountPath: /var/log/app
    - name: reader
      image: busybox:1.36
      command: ["sleep", "1d"]
      volumeMounts:
        - name: logs
          mountPath: /data
EOF
kubectl -n vol-logs wait --for=condition=Ready pod/logger --timeout=90s
```

An `emptyDir` survives container restarts, but is deleted together with the Pod.

</details>
