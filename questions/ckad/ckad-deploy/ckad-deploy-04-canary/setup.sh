source /questions/_shared/exam.sh
fresh_ns ckad-canary
fresh_dir /course/ckad/canary
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: shop-stable
  namespace: ckad-canary
spec:
  replicas: 4
  selector:
    matchLabels:
      app: shop
      track: stable
  template:
    metadata:
      labels:
        app: shop
        track: stable
    spec:
      containers:
        - name: shop
          image: nginx:1.26-alpine
---
apiVersion: v1
kind: Service
metadata:
  name: shop
  namespace: ckad-canary
spec:
  selector:
    app: shop
  ports:
    - port: 80
YAML
kubectl -n ckad-canary rollout status deployment/shop-stable --timeout=180s
