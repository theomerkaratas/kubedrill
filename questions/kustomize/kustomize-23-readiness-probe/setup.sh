kubectl delete namespace k-catalog --ignore-not-found --timeout=120s
kubectl create namespace k-catalog
on "$CONTROLPLANE" 'rm -rf /course/k23 && mkdir -p /course/k23'
put /course/k23/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalog-api
spec:
  replicas: 1
  selector:
    matchLabels:
      app: catalog-api
  template:
    metadata:
      labels:
        app: catalog-api
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k23/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: catalog-api
spec:
  selector:
    app: catalog-api
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k23/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k23/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-catalog
EOF
kubectl apply -k /course/k23/overlays/prod
