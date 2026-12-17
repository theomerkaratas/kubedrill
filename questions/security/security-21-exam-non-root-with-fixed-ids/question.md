# Non-root with fixed IDs

Create Pod `worker` in Namespace `hx-id` (image `busybox:1.36`, command `sleep 1d`) which runs as user `2001` and group `3001`, and which the kubelet refuses to start as root.

<details>
<summary>Hint</summary>

`runAsUser`, `runAsGroup`, `runAsNonRoot`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: worker, namespace: hx-id}
spec:
  securityContext: {runAsUser: 2001, runAsGroup: 3001, runAsNonRoot: true}
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

</details>
