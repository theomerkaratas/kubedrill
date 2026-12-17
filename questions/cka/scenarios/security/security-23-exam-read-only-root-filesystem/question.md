# Read-only root filesystem

Create Pod `exporter` in Namespace `hx-ro` (image `busybox:1.36`, command `sleep 1d`) with a **read-only root filesystem**. The directory `/work` must still be writable.

<details>
<summary>Hint</summary>

`readOnlyRootFilesystem` plus an `emptyDir`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: exporter, namespace: hx-ro}
spec:
  volumes: [{name: work, emptyDir: {}}]
  containers:
    - name: c
      image: busybox:1.36
      command: [sleep, 1d]
      securityContext: {readOnlyRootFilesystem: true}
      volumeMounts: [{name: work, mountPath: /work}]
EOF
```

</details>
