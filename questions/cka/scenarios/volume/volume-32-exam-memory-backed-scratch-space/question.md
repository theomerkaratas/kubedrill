# Memory-backed scratch space

Create Pod `sorter` in Namespace `vx-fastio` (image `busybox:1.36`, command `sleep 1d`) with a scratch volume at `/scratch` which lives **in memory** and is limited to `64Mi`.

<details>
<summary>Hint</summary>

`emptyDir.medium` and `emptyDir.sizeLimit`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: sorter, namespace: vx-fastio}
spec:
  volumes: [{name: scratch, emptyDir: {medium: Memory, sizeLimit: 64Mi}}]
  containers:
    - {name: sorter, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: scratch, mountPath: /scratch}]}
EOF
```

</details>
