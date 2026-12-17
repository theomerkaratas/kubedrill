# Mount it read-only

Create a Pod `app` in Namespace `vo14` (image `busybox:1.36`, command `sleep 1d`) with an emptyDir mounted at `/data` **read-only**.

<details>
<summary>Hint 1</summary>

`readOnly` belongs to the mount, not to the volume.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: vo14}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: data, emptyDir: {}}]
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: data, mountPath: /data, readOnly: true}]}]
EOF
kubectl -n vo14 wait --for=condition=Ready pod --all --timeout=180s
```

This is per container: a second container could mount the same volume writable and fill it.

</details>
