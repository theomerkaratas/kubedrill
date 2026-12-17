# Default seccomp profile

Create Pod `parser` in Namespace `hx-sec` (image `busybox:1.36`, command `sleep 1d`) which runs with the container runtime's **default seccomp profile**.

<details>
<summary>Hint</summary>

`seccompProfile.type`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: parser, namespace: hx-sec}
spec:
  securityContext:
    seccompProfile: {type: RuntimeDefault}
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

</details>
