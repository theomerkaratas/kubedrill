kubectl delete namespace k-alpha --ignore-not-found --timeout=120s
kubectl create namespace k-alpha
on "$CONTROLPLANE" 'rm -rf /course/k1 && mkdir -p /course/k1'
put /course/k1/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: portal
spec:
  replicas: 1
  selector:
    matchLabels:
      app: portal
  template:
    metadata:
      labels:
        app: portal
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k1/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: portal
spec:
  selector:
    app: portal
  ports:
    - port: 80
      targetPort: 80
EOF
