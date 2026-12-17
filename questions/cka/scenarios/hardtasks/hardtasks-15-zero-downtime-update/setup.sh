source /questions/_shared/constraint.sh
fresh_dir /course/hard/15
fresh_ns hard-rollout
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: tickets
  namespace: hard-rollout
spec:
  replicas: 3
  selector:
    matchLabels: {app: tickets}
  template:
    metadata:
      labels: {app: tickets}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: nginx:1.27-alpine
YAML
kubectl -n hard-rollout rollout status deploy/tickets --timeout=180s
