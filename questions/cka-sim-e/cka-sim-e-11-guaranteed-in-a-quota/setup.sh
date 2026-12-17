source /questions/_shared/exam.sh
fresh_ns e-trading
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ResourceQuota
metadata: {name: trading, namespace: e-trading}
spec:
  hard: {requests.cpu: 600m, requests.memory: 768Mi}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: trading, namespace: e-trading}
spec:
  replicas: 3
  strategy: {type: Recreate}
  selector: {matchLabels: {app: trading}}
  template:
    metadata: {labels: {app: trading}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: trading
          image: nginx:1.27-alpine
YAML
