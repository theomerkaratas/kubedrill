kubectl delete namespace k-store --ignore-not-found --timeout=120s
kubectl create namespace k-store
on "$CONTROLPLANE" 'rm -rf /course/k16 && mkdir -p /course/k16'
put /course/k16/base/cart.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cart
  labels:
    app: cart
    tier: backend
spec:
  replicas: 1
  selector:
    matchLabels:
      app: cart
  template:
    metadata:
      labels:
        app: cart
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k16/base/pricing.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: pricing
  labels:
    app: pricing
    tier: backend
spec:
  replicas: 1
  selector:
    matchLabels:
      app: pricing
  template:
    metadata:
      labels:
        app: pricing
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k16/base/web.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
  labels:
    app: web
    tier: frontend
spec:
  replicas: 1
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k16/base/kustomization.yaml <<'EOF'
resources:
  - cart.yaml
  - pricing.yaml
  - web.yaml
EOF
put /course/k16/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
namespace: k-store
EOF
kubectl apply -k /course/k16/overlays/prod
