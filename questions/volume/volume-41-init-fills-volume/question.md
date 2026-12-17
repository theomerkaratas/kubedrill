# Fill a volume before the app starts

Create Pod `boot` in `volume-41`: an init container `fetch` (`busybox:1.36`) writes the word `ready` to `/work/state`, and the main container `app` (`nginx:1.27-alpine`) sees that file at `/data/state`.

<details>
<summary>Hint</summary>

One emptyDir, mounted at `/work` and at `/data`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: boot, namespace: volume-41}
spec:
  terminationGracePeriodSeconds: 1
  initContainers:
    - {name: fetch, image: "busybox:1.36", command: [sh, -c, "echo ready > /work/state"], volumeMounts: [{name: v, mountPath: /work}]}
  containers:
    - {name: app, image: "nginx:1.27-alpine", volumeMounts: [{name: v, mountPath: /data}]}
  volumes: [{name: v, emptyDir: {}}]
YAML
kubectl -n volume-41 wait --for=condition=Ready pod/boot --timeout=180s
```

</details>
