# A claim per replica

Create StatefulSet `notes` in `volume-45` with `2` replicas of `nginx:1.27-alpine` (label `app=notes`), where every replica gets its **own** claim of `25Mi` from template `data`, mounted at `/data`.

<details>
<summary>Hint</summary>

`spec.volumeClaimTemplates`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: notes, namespace: volume-45}
spec:
  serviceName: notes
  replicas: 2
  selector: {matchLabels: {app: notes}}
  template:
    metadata: {labels: {app: notes}}
    spec:
      terminationGracePeriodSeconds: 1
      containers: [{name: web, image: "nginx:1.27-alpine", volumeMounts: [{name: data, mountPath: /data}]}]
  volumeClaimTemplates:
    - metadata: {name: data}
      spec:
        accessModes: [ReadWriteOnce]
        resources: {requests: {storage: 25Mi}}
YAML
kubectl -n volume-45 rollout status sts notes --timeout=240s
```

</details>
