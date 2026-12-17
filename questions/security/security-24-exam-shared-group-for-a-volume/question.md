# Shared group for a volume

Create Pod `uploader` in Namespace `hx-fs` (image `busybox:1.36`, command `sleep 1d`) running as user `1500`, with an emptyDir at `/incoming` that is owned by group `4500`.

<details>
<summary>Hint</summary>

`fsGroup` is set on the Pod, not the container.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: uploader, namespace: hx-fs}
spec:
  securityContext: {runAsUser: 1500, fsGroup: 4500}
  volumes: [{name: in, emptyDir: {}}]
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: in, mountPath: /incoming}]}
EOF
```

</details>
