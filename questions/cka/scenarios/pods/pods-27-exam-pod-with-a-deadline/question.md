# Pod with a deadline

Create Pod `scan` in Namespace `ox-time` (image `busybox:1.36`, command `sleep 1d`) which is never restarted and is terminated by Kubernetes after it has been active for `3600` seconds.

<details>
<summary>Hint</summary>

`activeDeadlineSeconds` and `restartPolicy`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: scan, namespace: ox-time}
spec:
  restartPolicy: Never
  activeDeadlineSeconds: 3600
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

</details>
