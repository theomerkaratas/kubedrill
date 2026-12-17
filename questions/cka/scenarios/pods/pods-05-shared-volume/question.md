# Two containers, one directory

Create a Pod `app` in Namespace `pd05` with two `busybox:1.36` containers: `writer` runs `sh -c "echo hello > /data/msg; sleep 1d"` and `reader` runs `sleep 1d`. Both mount the same emptyDir at `/data`.

<details>
<summary>Hint 1</summary>

One entry in `volumes`, one `volumeMounts` in each container.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: pd05}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: data, emptyDir: {}}]
  containers:
    - name: writer
      image: busybox:1.36
      command: [sh, -c, "echo hello > /data/msg; sleep 1d"]
      volumeMounts: [{name: data, mountPath: /data}]
    - name: reader
      image: busybox:1.36
      command: [sleep, 1d]
      volumeMounts: [{name: data, mountPath: /data}]
EOF
kubectl -n pd05 wait --for=condition=Ready pod --all --timeout=180s
```

This is the basis of every log-shipping sidecar.

</details>
