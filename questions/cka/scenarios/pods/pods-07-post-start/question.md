# Run something right after start

Create a Pod `app` in Namespace `pd07` (image `busybox:1.36`, command `sleep 1d`) with a `postStart` hook that runs `touch /tmp/started` in the container.

<details>
<summary>Hint 1</summary>

`lifecycle.postStart.exec.command`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: pd07}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      lifecycle:
        postStart:
          exec: {command: [touch, /tmp/started]}
EOF
kubectl -n pd07 wait --for=condition=Ready pod --all --timeout=180s
```

If the hook fails, the container is killed. It is not a place for anything optional.

</details>
