kubectl delete namespace k-payments --ignore-not-found --timeout=120s
kubectl create namespace k-payments
on "$CONTROLPLANE" 'rm -rf /course/k25 && mkdir -p /course/k25'
put /course/k25/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: payments-api
spec:
  replicas: 1
  selector:
    matchLabels:
      app: payments-api
  template:
    metadata:
      labels:
        app: payments-api
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k25/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: payments-api
spec:
  selector:
    app: payments-api
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k25/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k25/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-payments
EOF
kubectl apply -k /course/k25/overlays/prod
