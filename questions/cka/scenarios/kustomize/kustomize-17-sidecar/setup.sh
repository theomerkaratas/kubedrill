kubectl delete namespace k-audit --ignore-not-found --timeout=120s
kubectl create namespace k-audit
on "$CONTROLPLANE" 'rm -rf /course/k17 && mkdir -p /course/k17'
put /course/k17/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: audit-app
  labels:
    app: audit-app
spec:
  replicas: 1
  selector:
    matchLabels:
      app: audit-app
  template:
    metadata:
      labels:
        app: audit-app
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k17/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: audit-app
spec:
  selector:
    app: audit-app
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k17/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k17/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-audit
EOF
kubectl apply -k /course/k17/overlays/prod
