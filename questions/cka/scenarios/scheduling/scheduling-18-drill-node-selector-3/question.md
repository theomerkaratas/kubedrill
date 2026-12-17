# Drill: Pin a Pod with nodeSelector (3/5)

In Namespace `drscg18` the node `cka-worker` has the label `kubedrill.io/team=search`. Create a Pod `app` (image `nginx:1.27-alpine`) that can **only run on nodes with that label**.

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
metadata: {name: app, namespace: drscg18}
spec:
  nodeSelector: {kubedrill.io/team: search}
  containers:
    - {name: app, image: "nginx:1.27-alpine"}
EOF
```

Try the next repetition without looking at the solution.

</details>
