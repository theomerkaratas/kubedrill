# Init container prepares content

Create Pod `page` in Namespace `ox-init`: an init container (`busybox:1.36`) writes the text `built-by-init` to `index.html` on an emptyDir, and the main container `nginx:1.27-alpine` serves that file from `/usr/share/nginx/html`.

<details>
<summary>Hint</summary>

The init container and nginx mount the same volume.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: page, namespace: ox-init}
spec:
  volumes: [{name: html, emptyDir: {}}]
  initContainers:
    - {name: build, image: "busybox:1.36", command: [sh, -c, "echo built-by-init > /out/index.html"], volumeMounts: [{name: html, mountPath: /out}]}
  containers:
    - {name: web, image: "nginx:1.27-alpine", volumeMounts: [{name: html, mountPath: /usr/share/nginx/html}]}
EOF
```

</details>
