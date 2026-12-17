# Command and arguments

Create Pod `greeter` in Namespace `ox-args` with image `busybox:1.36`. Its **command** must be `/bin/echo` and its **arguments** `exam` and `ready`, as separate fields. It runs once and is not restarted.

<details>
<summary>Hint</summary>

`command` replaces ENTRYPOINT, `args` replaces CMD.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: greeter, namespace: ox-args}
spec:
  restartPolicy: Never
  containers:
    - {name: c, image: "busybox:1.36", command: [/bin/echo], args: [exam, ready]}
EOF
```

</details>
