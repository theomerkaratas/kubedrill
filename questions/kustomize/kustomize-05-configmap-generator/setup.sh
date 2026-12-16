kubectl delete namespace k-theme --ignore-not-found --timeout=120s
kubectl create namespace k-theme
on "$CONTROLPLANE" 'rm -rf /course/k5 && mkdir -p /course/k5'
put /course/k5/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: theme
spec:
  replicas: 1
  selector:
    matchLabels:
      app: theme
  template:
    metadata:
      labels:
        app: theme
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k5/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: theme
spec:
  selector:
    app: theme
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k5/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k5/overlays/dev/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-theme
EOF
kubectl apply -k /course/k5/overlays/dev
