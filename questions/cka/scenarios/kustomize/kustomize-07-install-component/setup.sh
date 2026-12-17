kubectl delete namespace k-monitoring --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/k7 && mkdir -p /course/k7'
kubectl -n default delete deployment,service status-page --ignore-not-found
put /course/k7/status-page/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: status-page
spec:
  replicas: 1
  selector:
    matchLabels:
      app: status-page
  template:
    metadata:
      labels:
        app: status-page
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k7/status-page/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: status-page
spec:
  selector:
    app: status-page
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k7/status-page/kustomization.yaml <<'EOF'
namespace: default
resources:
  - deployment.yaml
  - service.yaml
EOF
