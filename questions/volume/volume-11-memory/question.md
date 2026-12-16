# A volume in RAM

Create a Pod `app` in Namespace `vo11` (image `busybox:1.36`, command `sleep 1d`) with a **memory-backed** emptyDir mounted at `/data`.

<details>
<summary>Hint 1</summary>

`emptyDir: {medium: Memory}`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: vo11}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: data, emptyDir: {medium: Memory}}]
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: data, mountPath: /data}]}]
EOF
kubectl -n vo11 wait --for=condition=Ready pod --all --timeout=180s
```

Run `df -h /data` in the Pod and you will see tmpfs.

</details>
