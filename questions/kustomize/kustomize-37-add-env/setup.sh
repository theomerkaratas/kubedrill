kubectl delete namespace k-billing-web --ignore-not-found --timeout=120s
kubectl create namespace k-billing-web
on "$CONTROLPLANE" 'rm -rf /course/k37 && mkdir -p /course/k37'
put /course/k37/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: billing-web
spec:
  replicas: 1
  selector:
    matchLabels:
      app: billing-web
  template:
    metadata:
      labels:
        app: billing-web
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k37/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: billing-web
spec:
  selector:
    app: billing-web
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k37/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k37/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-billing-web
EOF
kubectl apply -k /course/k37/overlays/prod
