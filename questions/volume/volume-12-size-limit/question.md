# Cap a scratch volume

Create a Pod `app` in Namespace `vo12` (image `busybox:1.36`, command `sleep 1d`) with an emptyDir mounted at `/data`, limited to `64Mi`.

<details>
<summary>Hint 1</summary>

`sizeLimit` is a field of `emptyDir`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: vo12}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: data, emptyDir: {sizeLimit: 64Mi}}]
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: data, mountPath: /data}]}]
EOF
kubectl -n vo12 wait --for=condition=Ready pod --all --timeout=180s
```

The kubelet checks the usage periodically, so eviction is not instant.

</details>
