kubectl delete namespace k-mailbox --ignore-not-found --timeout=120s
kubectl create namespace k-mailbox
on "$CONTROLPLANE" 'rm -rf /course/k32 && mkdir -p /course/k32'
put /course/k32/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: mailbox
spec:
  replicas: 1
  selector:
    matchLabels:
      app: mailbox
  template:
    metadata:
      labels:
        app: mailbox
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k32/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: mailbox
spec:
  selector:
    app: mailbox
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k32/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k32/overlays/test/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-mailbox
EOF
