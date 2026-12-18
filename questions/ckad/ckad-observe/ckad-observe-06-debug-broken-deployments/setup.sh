source /questions/_shared/exam.sh
fresh_ns ckad-debug-broken-deployments
fresh_dir /course/ckad/debug-broken-deployments
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: frontend
  namespace: ckad-debug-broken-deployments
spec:
  replicas: 2
  selector:
    matchLabels:
      app: frontend
  template:
    metadata:
      labels:
        app: frontend
    spec:
      containers:
        - name: frontend
          image: nginx:1.27-alpne
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: worker
  namespace: ckad-debug-broken-deployments
spec:
  replicas: 1
  selector:
    matchLabels:
      app: worker
  template:
    metadata:
      labels:
        app: worker
    spec:
      containers:
        - name: worker
          image: busybox:1.36
          command: ["sh", "-c", "ech working; sleep 3600"]
YAML
