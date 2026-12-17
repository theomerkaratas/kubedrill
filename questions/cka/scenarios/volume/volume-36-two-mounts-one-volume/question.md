# One volume, two paths

Create Pod `pair` in `volume-36` with containers `a` and `b` (both `busybox:1.36`, running `sleep infinity`) sharing an emptyDir `work`, mounted at `/out` in `a` and at `/in` in `b`.

<details>
<summary>Hint</summary>

`volumes` belongs to the Pod, `volumeMounts` to each container.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: pair, namespace: volume-36}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - {name: a, image: "busybox:1.36", command: [sleep, infinity], volumeMounts: [{name: work, mountPath: /out}]}
    - {name: b, image: "busybox:1.36", command: [sleep, infinity], volumeMounts: [{name: work, mountPath: /in}]}
  volumes: [{name: work, emptyDir: {}}]
YAML
kubectl -n volume-36 wait --for=condition=Ready pod/pair --timeout=180s
```

</details>
