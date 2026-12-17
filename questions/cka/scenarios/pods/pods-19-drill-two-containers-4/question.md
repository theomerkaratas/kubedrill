# Drill: A Pod with two containers (4/5)

In Namespace `drpos19` create a Pod `crm` with two containers: `app` (image `nginx:1.27-alpine`) and `agent` (image `busybox:1.36`, command `sleep 1d`).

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
metadata: {name: crm, namespace: drpos19}
spec:
  containers:
    - {name: app, image: "nginx:1.27-alpine"}
    - {name: agent, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

Try the next repetition without looking at the solution.

</details>
