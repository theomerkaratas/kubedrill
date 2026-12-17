# Config files from a ConfigMap

ConfigMap `site` in `volume-40` has two keys. Create Pod `web` (image `nginx:1.27-alpine`) which sees **only** the key `index.html`, as the file `/usr/share/nginx/html/index.html`.

<details>
<summary>Hint</summary>

`configMap.items` with `key` and `path`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: web, namespace: volume-40}
spec:
  terminationGracePeriodSeconds: 1
  containers: [{name: web, image: "nginx:1.27-alpine", volumeMounts: [{name: site, mountPath: /usr/share/nginx/html}]}]
  volumes:
    - name: site
      configMap:
        name: site
        items: [{key: index.html, path: index.html}]
YAML
kubectl -n volume-40 wait --for=condition=Ready pod/web --timeout=180s
```

</details>
