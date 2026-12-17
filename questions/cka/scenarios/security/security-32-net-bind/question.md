# One capability only

Create Pod `minimal` in `security-32` (image `busybox:1.36`, `sleep infinity`) with **all** capabilities dropped except `NET_BIND_SERVICE`.

<details>
<summary>Hint</summary>

`securityContext.capabilities` on the container.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: minimal, namespace: security-32}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: c
      image: busybox:1.36
      command: [sleep, infinity]
      securityContext: {capabilities: {drop: [ALL], add: [NET_BIND_SERVICE]}}
YAML
```

</details>
