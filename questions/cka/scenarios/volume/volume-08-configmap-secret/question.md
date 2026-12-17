# Config and credentials

Namespace `vol-portal` contains a ConfigMap `portal-config` (key `app.conf`) and a Secret `portal-creds` (key `token`).

Create a Pod named `portal` in that Namespace, image `nginx:1.25-alpine`, so that:

1. The key `app.conf` is available as the file `/etc/nginx/app.conf`
2. All other files which the image ships in `/etc/nginx` are **still there**
3. The Secret is mounted **read-only** at `/etc/creds`

<details>
<summary>Hint 1</summary>

Mounting a volume on a directory hides everything the image has in that directory.

</details>

<details>
<summary>Hint 2</summary>

Use `subPath: app.conf` with `mountPath: /etc/nginx/app.conf` to mount a single file.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata:
  name: portal
  namespace: vol-portal
spec:
  volumes:
    - name: config
      configMap:
        name: portal-config
    - name: creds
      secret:
        secretName: portal-creds
  containers:
    - name: nginx
      image: nginx:1.25-alpine
      volumeMounts:
        - name: config
          mountPath: /etc/nginx/app.conf
          subPath: app.conf
        - name: creds
          mountPath: /etc/creds
          readOnly: true
EOF
kubectl -n vol-portal wait --for=condition=Ready pod/portal --timeout=110s
```

A file mounted with `subPath` does not receive updates when the ConfigMap changes. The Pod has to be recreated.

</details>
