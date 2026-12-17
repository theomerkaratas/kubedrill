# One directory from two sources

Namespace `hard-config` has ConfigMap `app-settings` and Secret `app-credentials`. Create a Pod `reader` (image `busybox:1.36`, command `sleep 1d`) which sees exactly these two files, in one volume mounted at `/etc/app`:

- `/etc/app/config.ini` with the value of key `settings` from the ConfigMap
- `/etc/app/password` with the value of key `db-password` from the Secret

No other key of either object may appear in the directory.

<details>
<summary>Hint</summary>

`volumes[].projected.sources`, with `items` on each source.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: reader, namespace: hard-config}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: main
      image: busybox:1.36
      command: [sleep, 1d]
      volumeMounts:
        - {name: app, mountPath: /etc/app}
  volumes:
    - name: app
      projected:
        sources:
          - configMap:
              name: app-settings
              items: [{key: settings, path: config.ini}]
          - secret:
              name: app-credentials
              items: [{key: db-password, path: password}]
EOF
kubectl -n hard-config wait --for=condition=Ready pod/reader --timeout=180s
```

</details>
