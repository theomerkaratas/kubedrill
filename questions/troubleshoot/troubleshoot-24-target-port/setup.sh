source /questions/_shared/learn.sh
fresh_ns ts24
fresh_dir /course/ts24
kubectl apply -f - <<EOF
apiVersion: apps/v1
kind: Deployment
metadata: {name: web, namespace: ts24}
spec:
  replicas: 1
  selector:
    matchLabels: {app: web}
  template:
    metadata:
      labels: {app: web}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: web
          image: nginx:1.27-alpine
EOF
kubectl -n ts24 rollout status deploy/web --timeout=180s
kubectl -n ts24 expose deploy web --port=80 --target-port=8088
