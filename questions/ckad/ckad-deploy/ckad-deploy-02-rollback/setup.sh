source /questions/_shared/exam.sh
fresh_ns ckad-rollback
fresh_dir /course/ckad/rollback
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api
  namespace: ckad-rollback
spec:
  replicas: 3
  selector:
    matchLabels:
      app: api
  template:
    metadata:
      labels:
        app: api
    spec:
      containers:
        - name: api
          image: nginx:1.27-alpine
YAML
kubectl -n ckad-rollback rollout status deployment/api --timeout=180s
kubectl -n ckad-rollback set image deployment/api api=nginx:1.99-does-not-exist
