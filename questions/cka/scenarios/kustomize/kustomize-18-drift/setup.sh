kubectl delete namespace k-drift --ignore-not-found --timeout=120s
kubectl create namespace k-drift
on "$CONTROLPLANE" 'rm -rf /course/k18 && mkdir -p /course/k18'
put /course/k18/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gateway
  labels:
    app: gateway
spec:
  replicas: 1
  selector:
    matchLabels:
      app: gateway
  template:
    metadata:
      labels:
        app: gateway
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k18/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: gateway
spec:
  selector:
    app: gateway
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k18/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k18/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-drift
replicas:
  - name: gateway
    count: 2
images:
  - name: nginx
    newTag: 1.27-alpine
EOF
kubectl apply -k /course/k18/overlays/prod
kubectl -n k-drift scale deployment gateway --replicas=4
kubectl -n k-drift set image deployment/gateway nginx=nginx:1.26-alpine
