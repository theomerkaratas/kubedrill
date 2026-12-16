kubectl delete namespace k-checkout-staging --ignore-not-found --timeout=120s
kubectl create namespace k-checkout-staging
kubectl delete namespace k-checkout-prod --ignore-not-found --timeout=120s
kubectl create namespace k-checkout-prod
on "$CONTROLPLANE" 'rm -rf /course/k10 && mkdir -p /course/k10'
put /course/k10/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: checkout
spec:
  replicas: 1
  selector:
    matchLabels:
      app: checkout
  template:
    metadata:
      labels:
        app: checkout
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k10/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: checkout
spec:
  selector:
    app: checkout
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k10/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k10/overlays/staging/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-checkout-staging
EOF
put /course/k10/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-checkout-prod
EOF
