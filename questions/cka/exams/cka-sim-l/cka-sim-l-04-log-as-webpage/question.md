# Serve a log file as a web page

In Namespace `l-multi`, create Pod `greeter`:

1. Container `writer`, image `busybox:1.36`, which keeps appending the current date followed by `hello from the writer` to `/log/app.log`
2. Container `server`, image `nginx:1.27-alpine`, which serves that file from `/usr/share/nginx/html`

The file must keep its name: it has to be available as `/app.log` over HTTP on port `80`.

<details>
<summary>Hint</summary>

One `emptyDir`, mounted at `/log` in the first container and at `/usr/share/nginx/html` in the second.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: greeter, namespace: l-multi}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: writer
      image: busybox:1.36
      command: [sh, -c, 'while true; do echo "$(date) hello from the writer" >> /log/app.log; sleep 5; done']
      volumeMounts: [{name: log, mountPath: /log}]
    - name: server
      image: nginx:1.27-alpine
      volumeMounts: [{name: log, mountPath: /usr/share/nginx/html}]
  volumes:
    - name: log
      emptyDir: {}
EOF
kubectl -n l-multi wait --for=condition=Ready pod/greeter --timeout=180s
```

</details>
