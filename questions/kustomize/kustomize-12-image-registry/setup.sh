kubectl delete namespace k-mirror --ignore-not-found --timeout=120s
kubectl create namespace k-mirror
on "$CONTROLPLANE" 'rm -rf /course/k12 && mkdir -p /course/k12'
put /course/k12/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: mirror-web
  labels:
    app: mirror-web
spec:
  replicas: 1
  selector:
    matchLabels:
      app: mirror-web
  template:
    metadata:
      labels:
        app: mirror-web
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k12/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: mirror-web
spec:
  selector:
    app: mirror-web
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k12/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k12/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-mirror
EOF
kubectl apply -k /course/k12/overlays/prod
