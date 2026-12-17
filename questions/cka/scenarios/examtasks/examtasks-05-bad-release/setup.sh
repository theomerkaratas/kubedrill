source /questions/_shared/constraint.sh
fresh_ns storefront
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
  namespace: storefront
spec:
  replicas: 3
  selector:
    matchLabels: {app: web}
  template:
    metadata:
      labels: {app: web}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: nginx:1.27-alpine
YAML
kubectl -n storefront rollout status deploy/web --timeout=180s
kubectl -n storefront set image deploy/web main=nginx:1.27-alpne
freeze t05 deploy/web storefront '{.metadata.uid} {.spec.replicas}'
