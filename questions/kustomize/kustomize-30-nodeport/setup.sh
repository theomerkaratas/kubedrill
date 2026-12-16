kubectl delete namespace k-docs --ignore-not-found --timeout=120s
kubectl create namespace k-docs
on "$CONTROLPLANE" 'rm -rf /course/k30 && mkdir -p /course/k30'
put /course/k30/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: docs-site
spec:
  replicas: 1
  selector:
    matchLabels:
      app: docs-site
  template:
    metadata:
      labels:
        app: docs-site
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k30/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: docs-site
spec:
  selector:
    app: docs-site
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k30/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k30/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-docs
EOF
kubectl apply -k /course/k30/overlays/prod
