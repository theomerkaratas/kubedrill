source /questions/_shared/learn.sh
fresh_ns project-orion
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: ledger, namespace: project-orion}
spec:
  clusterIP: None
  selector: {app: ledger}
  ports: [{port: 80}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: ledger, namespace: project-orion}
spec:
  replicas: 3
  serviceName: ledger
  selector:
    matchLabels: {app: ledger}
  template:
    metadata:
      labels: {app: ledger}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: db
          image: busybox:1.36
          command: [sleep, 1d]
EOF
kubectl -n project-orion rollout status statefulset/ledger --timeout=180s
