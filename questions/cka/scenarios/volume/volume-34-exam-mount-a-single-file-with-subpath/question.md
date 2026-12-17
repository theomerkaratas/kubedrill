# Mount a single file with subPath

ConfigMap `robots` in Namespace `vx-web` has the key `robots.txt`. Create Pod `site` (image `nginx:1.27-alpine`) which has that file at `/usr/share/nginx/html/robots.txt`, **without hiding** the `index.html` that the image ships in the same directory.

<details>
<summary>Hint</summary>

`volumeMounts[].subPath`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: site, namespace: vx-web}
spec:
  volumes: [{name: r, configMap: {name: robots}}]
  containers:
    - name: site
      image: nginx:1.27-alpine
      volumeMounts: [{name: r, mountPath: /usr/share/nginx/html/robots.txt, subPath: robots.txt}]
EOF
```

</details>
