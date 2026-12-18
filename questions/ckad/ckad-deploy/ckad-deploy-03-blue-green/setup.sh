source /questions/_shared/exam.sh
fresh_ns ckad-blue-green
fresh_dir /course/ckad/blue-green
for v in blue green; do
  image=nginx:1.26-alpine
  [ $v = green ] && image=nginx:1.27-alpine
  kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-$v
  namespace: ckad-blue-green
spec:
  replicas: 2
  selector:
    matchLabels:
      app: web
      version: $v
  template:
    metadata:
      labels:
        app: web
        version: $v
    spec:
      containers:
        - name: web
          image: $image
YAML
done
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata:
  name: web
  namespace: ckad-blue-green
spec:
  selector:
    app: web
    version: blue
  ports:
    - port: 80
YAML
kubectl -n ckad-blue-green rollout status deployment/web-blue --timeout=180s
kubectl -n ckad-blue-green rollout status deployment/web-green --timeout=180s
