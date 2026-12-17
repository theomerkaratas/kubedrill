# Drill: Run a container as a user ID (1/5)

In Namespace `drsey11` create a Pod `app` (image `busybox:1.36`, command `sleep 1d`) whose container runs as user ID `1001`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: drsey11}
spec:
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      securityContext: {runAsUser: 1001}
EOF
```

Try the next repetition without looking at the solution.

</details>
