source /questions/_shared/learn.sh
fresh_ns project-comet
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: queue, namespace: project-comet}
spec:
  clusterIP: None
  selector: {app: queue}
  ports: [{port: 80}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: queue, namespace: project-comet}
spec:
  replicas: 4
  serviceName: queue
  selector:
    matchLabels: {app: queue}
  template:
    metadata:
      labels: {app: queue}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: db
          image: busybox:1.36
          command: [sleep, 1d]
EOF
kubectl -n project-comet rollout status statefulset/queue --timeout=180s
