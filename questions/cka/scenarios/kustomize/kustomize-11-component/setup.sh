kubectl delete namespace k-portal-dev --ignore-not-found --timeout=120s
kubectl create namespace k-portal-dev
kubectl delete namespace k-portal-prod --ignore-not-found --timeout=120s
kubectl create namespace k-portal-prod
on "$CONTROLPLANE" 'rm -rf /course/k11 && mkdir -p /course/k11'
put /course/k11/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: portal-api
  labels:
    app: portal-api
spec:
  replicas: 1
  selector:
    matchLabels:
      app: portal-api
  template:
    metadata:
      labels:
        app: portal-api
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k11/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: portal-api
spec:
  selector:
    app: portal-api
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k11/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k11/overlays/dev/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-portal-dev
EOF
put /course/k11/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-portal-prod
EOF
