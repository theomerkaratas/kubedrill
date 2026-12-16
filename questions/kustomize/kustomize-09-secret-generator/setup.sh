kubectl delete namespace k-data --ignore-not-found --timeout=120s
kubectl create namespace k-data
on "$CONTROLPLANE" 'rm -rf /course/k9 && mkdir -p /course/k9'
put /course/k9/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: orders
spec:
  replicas: 1
  selector:
    matchLabels:
      app: orders
  template:
    metadata:
      labels:
        app: orders
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k9/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: orders
spec:
  selector:
    app: orders
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k9/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k9/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-data
EOF
kubectl apply -k /course/k9/overlays/prod
