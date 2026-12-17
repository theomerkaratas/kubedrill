source /questions/_shared/constraint.sh
fresh_dir /course/hard/20
fresh_ns hard-proxy
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: quote
  namespace: hard-proxy
spec:
  replicas: 2
  selector:
    matchLabels: {app: quote}
  template:
    metadata:
      labels: {app: quote}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: nginx:1.27-alpine
YAML
kubectl -n hard-proxy rollout status deploy/quote --timeout=180s
kubectl -n hard-proxy expose deploy quote --port=80
