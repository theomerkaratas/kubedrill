source /questions/_shared/exam.sh
fresh_ns ckad-fix-service
fresh_dir /course/ckad/fix-service
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: blog
  namespace: ckad-fix-service
spec:
  replicas: 2
  selector:
    matchLabels:
      app: blog
  template:
    metadata:
      labels:
        app: blog
    spec:
      containers:
        - name: blog
          image: nginx:1.27-alpine
---
apiVersion: v1
kind: Service
metadata:
  name: blog
  namespace: ckad-fix-service
spec:
  selector:
    app: blogs
  ports:
    - port: 80
      targetPort: 8080
YAML
kubectl -n ckad-fix-service run client --image=busybox:1.36 --command -- sleep 3600
kubectl -n ckad-fix-service rollout status deployment/blog --timeout=180s
kubectl -n ckad-fix-service wait --for=condition=Ready pod/client --timeout=180s
