source /questions/_shared/exam.sh
fresh_ns i-search
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ResourceQuota
metadata: {name: i-search-quota, namespace: i-search}
spec:
  hard: {requests.cpu: 400m, requests.memory: 512Mi, limits.cpu: 1600m, limits.memory: 1536Mi}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: search-api, namespace: i-search}
spec:
  replicas: 4
  selector: {matchLabels: {app: search-api}}
  template:
    metadata: {labels: {app: search-api}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: api
          image: nginx:1.27-alpine
          resources:
            requests: {cpu: 250m, memory: 256Mi}
            limits: {cpu: 350m, memory: 350Mi}
YAML
