source /questions/_shared/exam.sh
fresh_ns analytics
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ResourceQuota
metadata: {name: budget, namespace: analytics}
spec:
  hard: {requests.cpu: "1", requests.memory: 1Gi, limits.cpu: "2", limits.memory: 2Gi}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: workers, namespace: analytics}
spec:
  replicas: 4
  strategy: {type: Recreate}
  selector: {matchLabels: {app: workers}}
  template:
    metadata: {labels: {app: workers}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: worker
          image: nginx:1.27-alpine
          resources:
            requests: {cpu: 400m, memory: 450Mi}
            limits: {cpu: 800m, memory: 900Mi}
YAML
