# Prepare content with an init container

In Namespace `ckad-init-container` create a Pod `site`:

- an init container `fetch` (`busybox:1.36`) that writes the text `<h1>ready</h1>` to `/work/index.html`
- a container `web` (`nginx:1.27-alpine`) that serves that file from `/usr/share/nginx/html`
- an `emptyDir` volume shared by both (mounted at `/work` in the init container)

`wget -qO- localhost` inside the `web` container must print the text.

<details>
<summary>Hint 1</summary>

The same volume can be mounted at different paths in different containers.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: site
  namespace: ckad-init-container
spec:
  volumes:
    - name: html
      emptyDir: {}
  initContainers:
    - name: fetch
      image: busybox:1.36
      command: ["sh", "-c", "echo '<h1>ready</h1>' > /work/index.html"]
      volumeMounts:
        - name: html
          mountPath: /work
  containers:
    - name: web
      image: nginx:1.27-alpine
      volumeMounts:
        - name: html
          mountPath: /usr/share/nginx/html
EOF
```

</details>
