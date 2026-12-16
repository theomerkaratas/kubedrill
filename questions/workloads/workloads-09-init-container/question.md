# Do something before the app starts

Create a Pod `site` in Namespace `wl09`:

1. An `emptyDir` volume `html`
2. An init container `prepare`, image `busybox:1.36`, which writes `hello` into `/work/index.html` on that volume
3. A container `web`, image `nginx:1.27-alpine`, with the volume mounted at `/usr/share/nginx/html`

<details>
<summary>Hint 1</summary>

`initContainers` is a list next to `containers`.

</details>

<details>
<summary>Hint 2</summary>

Both containers mount the same volume, at different paths.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: site, namespace: wl09}
spec:
  volumes: [{name: html, emptyDir: {}}]
  initContainers:
    - name: prepare
      image: busybox:1.36
      command: [sh, -c, "echo hello > /work/index.html"]
      volumeMounts: [{name: html, mountPath: /work}]
  containers:
    - name: web
      image: nginx:1.27-alpine
      volumeMounts: [{name: html, mountPath: /usr/share/nginx/html}]
EOF
kubectl -n wl09 wait --for=condition=Ready pod/site --timeout=180s
```

By the time nginx starts, the init container has finished and the file is already there.

</details>
