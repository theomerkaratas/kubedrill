# Drill: A Pod with a toleration (1/5)

In Namespace `drscg21` create a Pod `app` (image `nginx:1.27-alpine`) that tolerates the taint `kubedrill.io/dedicated=web:NoSchedule`.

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
metadata: {name: app, namespace: drscg21}
spec:
  tolerations:
    - {key: kubedrill.io/dedicated, operator: Equal, value: web, effect: NoSchedule}
  containers:
    - {name: app, image: "nginx:1.27-alpine"}
EOF
```

Try the next repetition without looking at the solution.

</details>
