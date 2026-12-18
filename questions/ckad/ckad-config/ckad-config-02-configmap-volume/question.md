# Mount a ConfigMap as a file

ConfigMap `nginx-conf` in Namespace `ckad-configmap-volume` holds the key `default.conf` with a server block that listens on port `8081`.

Create a Pod `proxy` (`nginx:1.27-alpine`) that mounts that key as the file `/etc/nginx/conf.d/default.conf`. `wget -qO- 127.0.0.1:8081` inside the Pod must answer with `from configmap`.

<details>
<summary>Hint 1</summary>

Volume of type `configMap`, mounted with `subPath: default.conf`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: proxy
  namespace: ckad-configmap-volume
spec:
  volumes:
    - name: conf
      configMap:
        name: nginx-conf
  containers:
    - name: nginx
      image: nginx:1.27-alpine
      volumeMounts:
        - name: conf
          mountPath: /etc/nginx/conf.d/default.conf
          subPath: default.conf
YAML
```

</details>
