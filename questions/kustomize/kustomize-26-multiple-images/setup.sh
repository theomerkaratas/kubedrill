kubectl delete namespace k-inventory --ignore-not-found --timeout=120s
kubectl create namespace k-inventory
on "$CONTROLPLANE" 'rm -rf /course/k26 && mkdir -p /course/k26'
put /course/k26/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: inventory-api
spec:
  replicas: 1
  selector:
    matchLabels:
      app: inventory-api
  template:
    metadata:
      labels:
        app: inventory-api
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
        - name: heartbeat
          image: busybox:1.35
          command: ["sleep", "1d"]
EOF
put /course/k26/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: inventory-api
spec:
  selector:
    app: inventory-api
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k26/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k26/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-inventory
EOF
kubectl apply -k /course/k26/overlays/prod
