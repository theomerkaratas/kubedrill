source /questions/_shared/constraint.sh
fresh_ns docs-portal
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: handbook
  namespace: docs-portal
spec:
  replicas: 2
  selector:
    matchLabels: {app: handbook}
  template:
    metadata:
      labels: {app: handbook}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: nginx:1.27-alpine
YAML
kubectl -n docs-portal rollout status deploy/handbook --timeout=180s
kubectl -n docs-portal expose deploy handbook --port=80
freeze t13s service/handbook docs-portal '{.metadata.uid} {.spec}'
freeze t13d deploy/handbook docs-portal "$SAME_SPEC"
