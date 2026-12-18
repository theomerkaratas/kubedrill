# Ship logs with a sidecar container

In Namespace `ckad-sidecar-logs` create a Pod `webapp` with two containers, both `busybox:1.36`:

- `app` runs `sh -c 'while true; do echo "request served" >> /var/log/app.log; sleep 2; done'`
- `shipper` runs `tail -F /var/log/app.log`

Both mount the same `emptyDir` volume at `/var/log`. The line `request served` must show up in the logs of the `shipper` container.

<details>
<summary>Hint 1</summary>

The volume is listed once under `spec.volumes` and mounted in both containers with `volumeMounts`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: webapp
  namespace: ckad-sidecar-logs
spec:
  volumes:
    - name: logs
      emptyDir: {}
  containers:
    - name: app
      image: busybox:1.36
      command: ["sh", "-c", "while true; do echo \"request served\" >> /var/log/app.log; sleep 2; done"]
      volumeMounts:
        - name: logs
          mountPath: /var/log
    - name: shipper
      image: busybox:1.36
      command: ["tail", "-F", "/var/log/app.log"]
      volumeMounts:
        - name: logs
          mountPath: /var/log
EOF
```

</details>
