# Run as 2000:3000

Create Pod `ids` in `security-31` (image `busybox:1.36`, `sleep infinity`) whose process runs as user `2000` and group `3000`.

<details>
<summary>Hint</summary>

`spec.securityContext`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: ids, namespace: security-31}
spec:
  terminationGracePeriodSeconds: 1
  securityContext: {runAsUser: 2000, runAsGroup: 3000}
  containers: [{name: c, image: "busybox:1.36", command: [sleep, infinity]}]
YAML
kubectl -n security-31 wait --for=condition=Ready pod/ids --timeout=180s
```

</details>
