# Drill: A Pod with two containers (2/5)

In Namespace `drpos17` create a Pod `blog` with two containers: `site` (image `nginx:1.27-alpine`) and `sync` (image `busybox:1.36`, command `sleep 1d`).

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
metadata: {name: blog, namespace: drpos17}
spec:
  containers:
    - {name: site, image: "nginx:1.27-alpine"}
    - {name: sync, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

Try the next repetition without looking at the solution.

</details>
