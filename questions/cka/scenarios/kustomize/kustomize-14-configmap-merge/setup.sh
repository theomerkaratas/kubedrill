kubectl delete namespace k-settings --ignore-not-found --timeout=120s
kubectl create namespace k-settings
on "$CONTROLPLANE" 'rm -rf /course/k14 && mkdir -p /course/k14'
put /course/k14/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: notify
  labels:
    app: notify
spec:
  replicas: 1
  selector:
    matchLabels:
      app: notify
  template:
    metadata:
      labels:
        app: notify
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
          envFrom:
            - configMapRef:
                name: app-settings
EOF
put /course/k14/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
configMapGenerator:
  - name: app-settings
    literals:
      - LOG_LEVEL=info
      - TIMEOUT=30
      - REGION=global
EOF
put /course/k14/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-settings
EOF
kubectl apply -k /course/k14/overlays/prod
