# Drill: Run a container as a user ID (4/5)

In Namespace `drsey14` create a Pod `app` (image `busybox:1.36`, command `sleep 1d`) whose container runs as user ID `4004`.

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
metadata: {name: app, namespace: drsey14}
spec:
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      securityContext: {runAsUser: 4004}
EOF
```

Try the next repetition without looking at the solution.

</details>
