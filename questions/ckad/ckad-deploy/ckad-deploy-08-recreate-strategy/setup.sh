source /questions/_shared/exam.sh
fresh_ns ckad-recreate-strategy
fresh_dir /course/ckad/recreate-strategy
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: report
  namespace: ckad-recreate-strategy
spec:
  replicas: 3
  selector:
    matchLabels:
      app: report
  template:
    metadata:
      labels:
        app: report
    spec:
      containers:
        - name: report
          image: nginx:1.26-alpine
YAML
kubectl -n ckad-recreate-strategy rollout status deployment/report --timeout=180s
