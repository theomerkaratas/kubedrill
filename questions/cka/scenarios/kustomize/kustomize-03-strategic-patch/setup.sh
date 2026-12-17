kubectl delete namespace k-staging --ignore-not-found --timeout=120s
kubectl create namespace k-staging
on "$CONTROLPLANE" 'rm -rf /course/k3 && mkdir -p /course/k3'
put /course/k3/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: search
spec:
  replicas: 1
  selector:
    matchLabels:
      app: search
  template:
    metadata:
      labels:
        app: search
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k3/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: search
spec:
  selector:
    app: search
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k3/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k3/overlays/staging/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-staging
EOF
kubectl apply -k /course/k3/overlays/staging
