kubectl delete namespace k-orders --ignore-not-found --timeout=120s
kubectl create namespace k-orders
on "$CONTROLPLANE" 'rm -rf /course/k36 && mkdir -p /course/k36'
put /course/k36/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: orders-web
spec:
  replicas: 1
  selector:
    matchLabels:
      app: orders-web
  template:
    metadata:
      labels:
        app: orders-web
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k36/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: orders-web
spec:
  selector:
    app: orders-web
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k36/configmap.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: orders-web-config
data:
  CURRENCY: EUR
EOF
put /course/k36/kustomization.yaml <<'EOF'
namespace: k-orders
resources:
  - deployment.yaml
EOF
kubectl apply -k /course/k36
