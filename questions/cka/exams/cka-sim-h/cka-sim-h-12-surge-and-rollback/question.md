# Rollout settings, an upgrade and a rollback

In Namespace `h-stream`:

1. Create Deployment `stream-ui` with image `nginx:1.26-alpine`, `3` replicas, `maxUnavailable: 30%` and `maxSurge: 45%`, and wait until all Pods are ready
2. Upgrade the image to `nginx:1.27-alpine` and watch the rollout finish
3. Check the rollout history and write the number of the **current** revision into `/course/sim-h/12/revision.txt`
4. Roll the Deployment back to the older image

<details>
<summary>Hint</summary>

Set the strategy in the manifest before the first apply. `kubectl rollout history` shows the revision numbers.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n h-stream"
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: stream-ui, namespace: h-stream}
spec:
  replicas: 3
  strategy:
    rollingUpdate: {maxUnavailable: 30%, maxSurge: 45%}
  selector: {matchLabels: {app: stream-ui}}
  template:
    metadata: {labels: {app: stream-ui}}
    spec:
      containers: [{name: web, image: "nginx:1.26-alpine"}]
EOF
$n rollout status deployment stream-ui --timeout=180s
$n set image deployment stream-ui web=nginx:1.27-alpine
$n rollout status deployment stream-ui --timeout=180s
echo 2 > /course/sim-h/12/revision.txt
$n rollout undo deployment stream-ui
$n rollout status deployment stream-ui --timeout=180s
```

</details>
