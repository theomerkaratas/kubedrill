# Volumes per replica

Create StatefulSet `kv` in Namespace `vx-kv` with 2 replicas of `busybox:1.36` (command `sleep 1d`, serviceName `kv`). **Each replica** must get its own `100Mi` `ReadWriteOnce` volume named `data`, mounted at `/data`.

<details>
<summary>Hint</summary>

`volumeClaimTemplates`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: kv, namespace: vx-kv}
spec:
  replicas: 2
  serviceName: kv
  selector:
    matchLabels: {app: kv}
  template:
    metadata:
      labels: {app: kv}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: kv, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: data, mountPath: /data}]}
  volumeClaimTemplates:
    - metadata: {name: data}
      spec:
        accessModes: [ReadWriteOnce]
        resources: {requests: {storage: 100Mi}}
EOF
kubectl -n vx-kv rollout status sts kv --timeout=200s
```

</details>
