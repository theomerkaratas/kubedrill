# StatefulSet with its headless Service

In Namespace `team-orion`, create:

1. A headless Service `ledger` on port `80` selecting `app: ledger`
2. A StatefulSet `ledger` with 2 replicas of `nginx:1.27-alpine`, label `app: ledger`, governed by that Service
3. Each replica gets its own 64Mi `ReadWriteOnce` claim from a template named `data`, mounted at `/data`

<details>
<summary>Hint</summary>

Copy a StatefulSet from the docs. The default StorageClass of this cluster provisions the volumes.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: ledger, namespace: team-orion}
spec:
  clusterIP: None
  selector: {app: ledger}
  ports: [{port: 80}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: ledger, namespace: team-orion}
spec:
  serviceName: ledger
  replicas: 2
  selector: {matchLabels: {app: ledger}}
  template:
    metadata: {labels: {app: ledger}}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
          volumeMounts: [{name: data, mountPath: /data}]
  volumeClaimTemplates:
    - metadata: {name: data}
      spec:
        accessModes: [ReadWriteOnce]
        resources: {requests: {storage: 64Mi}}
EOF
kubectl -n team-orion rollout status statefulset ledger --timeout=240s
```

</details>
