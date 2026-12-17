source /questions/_shared/volumes.sh
fresh_ns vol-blog
kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: blog-content
  namespace: vol-blog
spec:
  accessModes: [ReadWriteOnce]
  resources:
    requests:
      storage: 200Mi
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: blog
  namespace: vol-blog
spec:
  replicas: 1
  selector:
    matchLabels:
      app: blog
  template:
    metadata:
      labels:
        app: blog
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
EOF
kubectl -n vol-blog rollout status deployment/blog --timeout=180s
