kubectl delete namespace k-qa --ignore-not-found --timeout=120s
kubectl create namespace k-qa
on "$CONTROLPLANE" 'rm -rf /course/k8 && mkdir -p /course/k8'
put /course/k8/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: search-api
spec:
  replicas: 1
  selector:
    matchLabels:
      app: search-api
  template:
    metadata:
      labels:
        app: search-api
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k8/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: search-api
spec:
  selector:
    app: search-api
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k8/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k8/overlays/qa/kustomization.yaml <<'EOF'
resources:
  - ../base
namespace: k-qa
nameprefix: qa-
images:
  - name: nginx
    tag: 1.27-alpine
EOF
