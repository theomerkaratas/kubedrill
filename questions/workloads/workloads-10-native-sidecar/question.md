# Add a native sidecar

Create a Pod `orders` in Namespace `wl10`:

1. Container `app`, image `busybox:1.36`, command `sh -c "while true; do date >> /logs/app.log; sleep 2; done"`
2. A **native sidecar** `logger`, image `busybox:1.36`, command `sh -c "touch /logs/app.log; tail -f /logs/app.log"`
3. Both share an `emptyDir` mounted at `/logs`

Check that `kubectl logs orders -c logger` shows the app's output.

<details>
<summary>Hint 1</summary>

The sidecar goes under `initContainers`.

</details>

<details>
<summary>Hint 2</summary>

Give it `restartPolicy: Always`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: orders, namespace: wl10}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: logs, emptyDir: {}}]
  initContainers:
    - name: logger
      image: busybox:1.36
      restartPolicy: Always
      command: [sh, -c, "touch /logs/app.log; tail -f /logs/app.log"]
      volumeMounts: [{name: logs, mountPath: /logs}]
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, "while true; do date >> /logs/app.log; sleep 2; done"]
      volumeMounts: [{name: logs, mountPath: /logs}]
EOF
kubectl -n wl10 wait --for=condition=Ready pod/orders --timeout=180s
sleep 5
```

Without `restartPolicy: Always`, Kubernetes would wait for `tail -f` to finish, which never happens, and the app would never start.

</details>
