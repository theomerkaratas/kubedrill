source /questions/_shared/exam.sh
fresh_ns ckad-rolling-update
fresh_dir /course/ckad/rolling-update
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
  namespace: ckad-rolling-update
spec:
  replicas: 4
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
        - name: web
          image: nginx:1.26-alpine
YAML
kubectl -n ckad-rolling-update rollout status deployment/web --timeout=180s
