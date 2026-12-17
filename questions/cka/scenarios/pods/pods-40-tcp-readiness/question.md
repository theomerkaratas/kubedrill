# Ready when the port is open

Create Pod `kv` in `pods-40` (image `redis:7-alpine`) which counts as ready only once TCP port `6379` accepts connections.

<details>
<summary>Hint</summary>

`readinessProbe.tcpSocket.port`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: kv, namespace: pods-40}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: redis
      image: redis:7-alpine
      readinessProbe: {tcpSocket: {port: 6379}}
YAML
kubectl -n pods-40 wait --for=condition=Ready pod/kv --timeout=180s
```

</details>
