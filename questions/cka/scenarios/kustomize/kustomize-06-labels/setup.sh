kubectl delete namespace k-ledger --ignore-not-found --timeout=120s
kubectl create namespace k-ledger
on "$CONTROLPLANE" 'rm -rf /course/k6 && mkdir -p /course/k6'
put /course/k6/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: ledger
spec:
  replicas: 1
  selector:
    matchLabels:
      app: ledger
  template:
    metadata:
      labels:
        app: ledger
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k6/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: ledger
spec:
  selector:
    app: ledger
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k6/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k6/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-ledger
EOF
kubectl apply -k /course/k6/overlays/prod
