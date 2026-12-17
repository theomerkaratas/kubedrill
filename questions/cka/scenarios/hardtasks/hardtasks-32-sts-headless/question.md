# A database skeleton

In Namespace `hardtasks-32` create headless Service `store` (port `6379`) and StatefulSet `store` with `2` replicas of `redis:7-alpine` that uses it as its service name. Both Pods must be ready.

<details>
<summary>Hint</summary>

`clusterIP: None`, and `spec.serviceName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Service
metadata: {name: store, namespace: hardtasks-32}
spec:
  clusterIP: None
  selector: {app: store}
  ports: [{port: 6379}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: store, namespace: hardtasks-32}
spec:
  serviceName: store
  replicas: 2
  selector: {matchLabels: {app: store}}
  template:
    metadata: {labels: {app: store}}
    spec:
      terminationGracePeriodSeconds: 1
      containers: [{name: redis, image: "redis:7-alpine"}]
YAML
kubectl -n hardtasks-32 rollout status statefulset store --timeout=240s
```

</details>
