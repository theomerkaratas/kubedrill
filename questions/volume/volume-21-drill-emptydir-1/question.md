# Drill: Mount an emptyDir (1/5)

In Namespace `drvoe21` create a Pod `app` (image `nginx:1.27-alpine`) with an emptyDir volume mounted at `/cache`.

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
metadata: {name: app, namespace: drvoe21}
spec:
  containers:
    - name: app
      image: nginx:1.27-alpine
      volumeMounts: [{name: scratch, mountPath: /cache}]
  volumes: [{name: scratch, emptyDir: {}}]
EOF
```

Try the next repetition without looking at the solution.

</details>
