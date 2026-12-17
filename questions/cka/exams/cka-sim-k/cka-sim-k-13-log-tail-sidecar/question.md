# Stream a log file to stdout

Pod `search-app` runs in Namespace `k-search`, and its manifest is in `/course/sim-k/13/search-app.yaml`. The application writes its log to `/var/log/search-app.log`.

A log shipper needs that log on stdout. Add a co-located container named `tailer` with image `busybox:1.36`, which runs `tail -f /var/log/search-app.log`, and recreate the Pod. Keep the manifest file up to date.

<details>
<summary>Hint</summary>

Both containers need to see the same directory: an `emptyDir` mounted at `/var/log` in both.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sim-k/13/search-app.yaml
cat > $f <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: search-app
  namespace: k-search
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, 'while true; do echo "$(date) query served" >> /var/log/search-app.log; sleep 3; done']
      volumeMounts: [{name: logs, mountPath: /var/log}]
    - name: tailer
      image: busybox:1.36
      command: [sh, -c, 'tail -f /var/log/search-app.log']
      volumeMounts: [{name: logs, mountPath: /var/log}]
  volumes:
    - name: logs
      emptyDir: {}
EOF
kubectl replace --force -f $f
kubectl -n k-search wait --for=condition=Ready pod/search-app --timeout=180s
```

</details>
