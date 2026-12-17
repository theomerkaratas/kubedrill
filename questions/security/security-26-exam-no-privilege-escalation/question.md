# No privilege escalation

Create Pod `converter` in Namespace `hx-esc` (image `busybox:1.36`, command `sleep 1d`) whose container can **never gain additional privileges**, for example through setuid binaries.

<details>
<summary>Hint</summary>

`allowPrivilegeEscalation`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: converter, namespace: hx-esc}
spec:
  containers:
    - name: c
      image: busybox:1.36
      command: [sleep, 1d]
      securityContext: {allowPrivilegeEscalation: false}
EOF
```

</details>
