kubectl delete namespace k-sandbox --ignore-not-found --timeout=120s
kubectl create namespace k-sandbox
on "$CONTROLPLANE" 'rm -rf /course/k24 && mkdir -p /course/k24'
put /course/k24/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: render
spec:
  replicas: 1
  selector:
    matchLabels:
      app: render
  template:
    metadata:
      labels:
        app: render
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
      nodeSelector:
        disk: nvme
EOF
put /course/k24/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: render
spec:
  selector:
    app: render
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k24/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k24/overlays/sandbox/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-sandbox
EOF
kubectl apply -k /course/k24/overlays/sandbox
