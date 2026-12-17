# Drill: Mount an emptyDir (2/5)

In Namespace `drvoe22` create a Pod `app` (image `nginx:1.27-alpine`) with an emptyDir volume mounted at `/tmp/work`.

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
metadata: {name: app, namespace: drvoe22}
spec:
  containers:
    - name: app
      image: nginx:1.27-alpine
      volumeMounts: [{name: scratch, mountPath: /tmp/work}]
  volumes: [{name: scratch, emptyDir: {}}]
EOF
```

Try the next repetition without looking at the solution.

</details>
