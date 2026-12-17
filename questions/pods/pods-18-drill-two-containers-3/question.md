# Drill: A Pod with two containers (3/5)

In Namespace `drpos18` create a Pod `wiki` with two containers: `pages` (image `nginx:1.27-alpine`) and `backup` (image `busybox:1.36`, command `sleep 1d`).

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
metadata: {name: wiki, namespace: drpos18}
spec:
  containers:
    - {name: pages, image: "nginx:1.27-alpine"}
    - {name: backup, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

Try the next repetition without looking at the solution.

</details>
