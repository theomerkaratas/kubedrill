kubectl delete namespace k-search-ui --ignore-not-found --timeout=120s
kubectl create namespace k-search-ui
on "$CONTROLPLANE" 'rm -rf /course/k33 && mkdir -p /course/k33'
put /course/k33/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: search-ui
spec:
  replicas: 1
  selector:
    matchLabels:
      app: search-ui
  template:
    metadata:
      labels:
        app: search-ui
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k33/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: search-ui
spec:
  selector:
    app: search-ui
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k33/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k33/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-search-ui
EOF
kubectl apply -k /course/k33/overlays/prod
