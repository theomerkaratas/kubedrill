kubectl delete namespace k-reports --ignore-not-found --timeout=120s
kubectl create namespace k-reports
on "$CONTROLPLANE" 'rm -rf /course/k4 && mkdir -p /course/k4'
put /course/k4/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: reports
spec:
  replicas: 1
  selector:
    matchLabels:
      app: reports
  template:
    metadata:
      labels:
        app: reports
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k4/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: reports
spec:
  selector:
    app: reports
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k4/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k4/overlays/live/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-reports
EOF
kubectl apply -k /course/k4/overlays/live
