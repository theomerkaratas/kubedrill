# Read-only, except /tmp

Create Pod `sealed` in `security-33` (image `busybox:1.36`, `sleep infinity`) with a read-only root filesystem, in which `/tmp` is still writable.

<details>
<summary>Hint</summary>

`readOnlyRootFilesystem: true` plus an emptyDir at /tmp.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: sealed, namespace: security-33}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: c
      image: busybox:1.36
      command: [sleep, infinity]
      securityContext: {readOnlyRootFilesystem: true}
      volumeMounts: [{name: tmp, mountPath: /tmp}]
  volumes: [{name: tmp, emptyDir: {}}]
YAML
kubectl -n security-33 wait --for=condition=Ready pod/sealed --timeout=180s
```

</details>
