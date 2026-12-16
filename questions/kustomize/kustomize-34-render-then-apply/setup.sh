kubectl delete namespace k-report-web --ignore-not-found --timeout=120s
kubectl create namespace k-report-web
on "$CONTROLPLANE" 'rm -rf /course/k34 && mkdir -p /course/k34'
put /course/k34/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: report-web
spec:
  replicas: 1
  selector:
    matchLabels:
      app: report-web
  template:
    metadata:
      labels:
        app: report-web
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k34/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: report-web
spec:
  selector:
    app: report-web
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k34/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k34/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-report-web
EOF
