kubectl delete namespace k-feed --ignore-not-found --timeout=120s
kubectl create namespace k-feed
on "$CONTROLPLANE" 'rm -rf /course/k38 && mkdir -p /course/k38'
put /course/k38/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: feed-web
spec:
  replicas: 1
  selector:
    matchLabels:
      app: feed-web
  template:
    metadata:
      labels:
        app: feed-web
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k38/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: feed-web
spec:
  selector:
    app: feed-web
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k38/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k38/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-feed
EOF
kubectl apply -k /course/k38/overlays/prod
