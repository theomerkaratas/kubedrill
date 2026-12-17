# Who owns the volume?

Create Pod `owner` in `security-37` (image `busybox:1.36`, `sleep infinity`, user `1000`) with an emptyDir at `/data` that belongs to group `4242`.

<details>
<summary>Hint</summary>

`spec.securityContext.fsGroup`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: owner, namespace: security-37}
spec:
  terminationGracePeriodSeconds: 1
  securityContext: {runAsUser: 1000, fsGroup: 4242}
  containers: [{name: c, image: "busybox:1.36", command: [sleep, infinity], volumeMounts: [{name: d, mountPath: /data}]}]
  volumes: [{name: d, emptyDir: {}}]
YAML
kubectl -n security-37 wait --for=condition=Ready pod/owner --timeout=180s
```

</details>
