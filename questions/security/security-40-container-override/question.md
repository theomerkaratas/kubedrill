# One container differs

Create Pod `mixed` in `security-40` with two containers `a` and `b` (`busybox:1.36`, `sleep infinity`). Both run as user `1500`, except `b`, which runs as `2500`.

<details>
<summary>Hint</summary>

Set runAsUser twice: on the Pod and on container b.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: mixed, namespace: security-40}
spec:
  terminationGracePeriodSeconds: 1
  securityContext: {runAsUser: 1500}
  containers:
    - {name: a, image: "busybox:1.36", command: [sleep, infinity]}
    - {name: b, image: "busybox:1.36", command: [sleep, infinity], securityContext: {runAsUser: 2500}}
YAML
kubectl -n security-40 wait --for=condition=Ready pod/mixed --timeout=180s
```

</details>
