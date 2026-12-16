kubectl delete namespace k-queue --ignore-not-found --timeout=120s
kubectl create namespace k-queue
on "$CONTROLPLANE" 'rm -rf /course/k31 && mkdir -p /course/k31'
put /course/k31/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: queue-web
spec:
  replicas: 1
  selector:
    matchLabels:
      app: queue-web
  template:
    metadata:
      labels:
        app: queue-web
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k31/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: queue-web
spec:
  selector:
    app: queue-web
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k31/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k31/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-queue
EOF
kubectl apply -k /course/k31/overlays/prod
