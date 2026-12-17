source /questions/_shared/exam.sh
fresh_ns g-orders
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ResourceQuota
metadata: {name: cpu-mem-quota, namespace: g-orders}
spec:
  hard: {requests.cpu: 600m, requests.memory: 600Mi, limits.cpu: 1500m, limits.memory: 1536Mi}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: orders-api, namespace: g-orders}
spec:
  replicas: 3
  selector: {matchLabels: {app: orders-api}}
  template:
    metadata: {labels: {app: orders-api}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: api
          image: nginx:1.27-alpine
          resources:
            requests: {cpu: 300m, memory: 300Mi}
            limits: {cpu: 400m, memory: 400Mi}
YAML
