# Drill: A Pod with two containers (5/5)

In Namespace `drpos20` create a Pod `docs` with two containers: `server` (image `nginx:1.27-alpine`) and `watcher` (image `busybox:1.36`, command `sleep 1d`).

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
metadata: {name: docs, namespace: drpos20}
spec:
  containers:
    - {name: server, image: "nginx:1.27-alpine"}
    - {name: watcher, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

Try the next repetition without looking at the solution.

</details>
