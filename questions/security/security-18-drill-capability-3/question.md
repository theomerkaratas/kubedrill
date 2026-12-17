# Drill: Add a capability (3/5)

In Namespace `drsey18` create a Pod `app` (image `busybox:1.36`, command `sleep 1d`) whose container has the additional capability `NET_RAW`.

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
metadata: {name: app, namespace: drsey18}
spec:
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      securityContext: {capabilities: {add: [NET_RAW]}}
EOF
```

Try the next repetition without looking at the solution.

</details>
