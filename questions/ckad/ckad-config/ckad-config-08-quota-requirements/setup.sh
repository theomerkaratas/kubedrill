source /questions/_shared/exam.sh
fresh_ns ckad-quota-requirements
fresh_dir /course/ckad/quota-requirements
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ResourceQuota
metadata:
  name: compute
  namespace: ckad-quota-requirements
spec:
  hard:
    pods: "5"
    requests.cpu: 500m
    requests.memory: 512Mi
    limits.cpu: "1"
    limits.memory: 1Gi
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: batch
  namespace: ckad-quota-requirements
spec:
  replicas: 2
  selector:
    matchLabels:
      app: batch
  template:
    metadata:
      labels:
        app: batch
    spec:
      containers:
        - name: batch
          image: nginx:1.27-alpine
YAML
