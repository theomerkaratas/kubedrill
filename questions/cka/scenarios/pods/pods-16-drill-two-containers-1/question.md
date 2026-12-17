# Drill: A Pod with two containers (1/5)

In Namespace `drpos16` create a Pod `shop` with two containers: `web` (image `nginx:1.27-alpine`) and `logger` (image `busybox:1.36`, command `sleep 1d`).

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
metadata: {name: shop, namespace: drpos16}
spec:
  containers:
    - {name: web, image: "nginx:1.27-alpine"}
    - {name: logger, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

Try the next repetition without looking at the solution.

</details>
