kubectl delete namespace k-live --ignore-not-found --timeout=120s
kubectl create namespace k-live
on "$CONTROLPLANE" 'rm -rf /course/k13 && mkdir -p /course/k13'
put /course/k13/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: billing-ui
  labels:
    app: billing-ui
spec:
  replicas: 1
  selector:
    matchLabels:
      app: billing-ui
  template:
    metadata:
      labels:
        app: billing-ui
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k13/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: billing-ui
spec:
  selector:
    app: billing-ui
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k13/base/debug-service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: debug-console
spec:
  selector:
    app: billing-ui
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k13/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
  - debug-service.yaml
EOF
put /course/k13/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-live
EOF
kubectl apply -k /course/k13/overlays/prod
