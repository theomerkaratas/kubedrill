# StatefulSet with stable DNS

In Namespace `wx-data` create a headless Service `cache` on port 80 and a StatefulSet `cache` with 2 replicas of `nginx:1.27-alpine`, so that the Pods get the DNS names `cache-0.cache` and `cache-1.cache`. Both Pods must be ready.

<details>
<summary>Hint</summary>

`clusterIP: None`, and `serviceName` in the StatefulSet.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: cache, namespace: wx-data}
spec:
  clusterIP: None
  selector: {app: cache}
  ports: [{port: 80}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: cache, namespace: wx-data}
spec:
  replicas: 2
  serviceName: cache
  selector:
    matchLabels: {app: cache}
  template:
    metadata:
      labels: {app: cache}
    spec:
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
kubectl -n wx-data rollout status sts cache --timeout=180s
```

</details>
