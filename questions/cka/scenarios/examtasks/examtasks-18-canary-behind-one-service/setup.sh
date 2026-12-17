source /questions/_shared/constraint.sh
fresh_ns catalogue
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalogue-v1
  namespace: catalogue
spec:
  replicas: 4
  selector:
    matchLabels: {app: catalogue, version: v1}
  template:
    metadata:
      labels: {app: catalogue, version: v1}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: nginx:1.27-alpine
YAML
kubectl -n catalogue rollout status deploy/catalogue-v1 --timeout=180s
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata: {name: catalogue, namespace: catalogue}
spec:
  selector: {app: catalogue}
  ports: [{port: 80}]
YAML
freeze t18s service/catalogue catalogue '{.metadata.uid} {.spec}'
freeze t18d deploy/catalogue-v1 catalogue '{.metadata.uid} {.spec.template}'
