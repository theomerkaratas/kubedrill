# Storage for every replica

In Namespace `e-metrics`, a headless Service `tsdb` exists. Create StatefulSet `tsdb`:

- image `nginx:1.27-alpine`, 2 replicas, label `app=tsdb`, governed by that Service
- each replica has its own `100Mi` `ReadWriteOnce` volume from StorageClass `standard`, using a claim template named `series`
- mounted at `/var/lib/tsdb`

<details>
<summary>Hint</summary>

`volumeClaimTemplates` sits next to `template`, not inside it.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: tsdb, namespace: e-metrics}
spec:
  serviceName: tsdb
  replicas: 2
  selector: {matchLabels: {app: tsdb}}
  template:
    metadata: {labels: {app: tsdb}}
    spec:
      containers:
        - name: tsdb
          image: nginx:1.27-alpine
          volumeMounts: [{name: series, mountPath: /var/lib/tsdb}]
  volumeClaimTemplates:
    - metadata: {name: series}
      spec:
        storageClassName: standard
        accessModes: [ReadWriteOnce]
        resources: {requests: {storage: 100Mi}}
EOF
kubectl -n e-metrics rollout status statefulset tsdb --timeout=240s
```

</details>
