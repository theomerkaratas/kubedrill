source /questions/_shared/learn.sh
fresh_ns project-delta
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: search, namespace: project-delta}
spec:
  clusterIP: None
  selector: {app: search}
  ports: [{port: 80}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: search, namespace: project-delta}
spec:
  replicas: 3
  serviceName: search
  selector:
    matchLabels: {app: search}
  template:
    metadata:
      labels: {app: search}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: db
          image: busybox:1.36
          command: [sleep, 1d]
EOF
kubectl -n project-delta rollout status statefulset/search --timeout=180s
