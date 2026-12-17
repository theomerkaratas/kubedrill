# Pods with stable names

In Namespace `wl15` create a headless Service `db` and a StatefulSet `db` with `2` replicas (label `app=db`, image `busybox:1.36`, command `sleep 1d`) that uses it.

<details>
<summary>Hint 1</summary>

A headless Service has `clusterIP: None`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Service
metadata: {name: db, namespace: wl15}
spec:
  clusterIP: None
  selector: {app: db}
  ports: [{port: 5432}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: db, namespace: wl15}
spec:
  serviceName: db
  replicas: 2
  selector:
    matchLabels: {app: db}
  template:
    metadata:
      labels: {app: db}
    spec:
      terminationGracePeriodSeconds: 0
      containers: [{name: db, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
kubectl -n wl15 rollout status statefulset/db --timeout=180s
```

They start in order: `db-1` is only created once `db-0` is ready.

</details>
