# A StatefulSet with stable names

In Namespace `h-queue`:

1. Create a **headless** Service `queue-peers` for Pods with label `app=queue`, port `6379`
2. Create StatefulSet `queue` with `2` replicas of `redis:7-alpine`, label `app=queue`, governed by that Service

Both Pods, `queue-0` and `queue-1`, must become ready.

<details>
<summary>Hint</summary>

Headless means `clusterIP: None`. The StatefulSet points to it with `serviceName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: queue-peers, namespace: h-queue}
spec:
  clusterIP: None
  selector: {app: queue}
  ports: [{port: 6379}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: queue, namespace: h-queue}
spec:
  serviceName: queue-peers
  replicas: 2
  selector: {matchLabels: {app: queue}}
  template:
    metadata: {labels: {app: queue}}
    spec:
      containers: [{name: redis, image: "redis:7-alpine"}]
EOF
kubectl -n h-queue rollout status statefulset queue --timeout=240s
```

</details>
