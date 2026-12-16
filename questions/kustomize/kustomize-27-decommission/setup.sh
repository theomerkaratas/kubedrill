kubectl delete namespace k-crm --ignore-not-found --timeout=120s
kubectl create namespace k-crm
on "$CONTROLPLANE" 'rm -rf /course/k27 && mkdir -p /course/k27'
put /course/k27/legacy/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: crm-legacy
spec:
  replicas: 1
  selector:
    matchLabels:
      app: crm-legacy
  template:
    metadata:
      labels:
        app: crm-legacy
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k27/legacy/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: crm-legacy
spec:
  selector:
    app: crm-legacy
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k27/legacy/kustomization.yaml <<'EOF'
namespace: k-crm
resources:
  - deployment.yaml
  - service.yaml
configMapGenerator:
  - name: crm-legacy-config
    literals:
      - MODE=readonly
EOF
put /course/k27/current/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: crm
spec:
  replicas: 1
  selector:
    matchLabels:
      app: crm
  template:
    metadata:
      labels:
        app: crm
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k27/current/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: crm
spec:
  selector:
    app: crm
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k27/current/kustomization.yaml <<'EOF'
namespace: k-crm
resources:
  - deployment.yaml
  - service.yaml
EOF
kubectl apply -k /course/k27/legacy
kubectl apply -k /course/k27/current
