source /questions/_shared/exam.sh
fresh_ns ckad-probes-add
fresh_dir /course/ckad/probes-add
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: shop
  namespace: ckad-probes-add
spec:
  replicas: 2
  selector:
    matchLabels:
      app: shop
  template:
    metadata:
      labels:
        app: shop
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
YAML
kubectl -n ckad-probes-add rollout status deployment/shop --timeout=180s
