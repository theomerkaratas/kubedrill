source /questions/_shared/constraint.sh
fresh_dir /course/hard/9
fresh_ns hard-init
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: rates-backend
  namespace: hard-init
spec:
  replicas: 1
  selector:
    matchLabels: {app: rates-backend}
  template:
    metadata:
      labels: {app: rates-backend}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: nginx:1.27-alpine
YAML
kubectl -n hard-init rollout status deploy/rates-backend --timeout=180s
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: consumer
  namespace: hard-init
spec:
  replicas: 1
  selector:
    matchLabels: {app: consumer}
  template:
    metadata:
      labels: {app: consumer}
    spec:
      terminationGracePeriodSeconds: 0
      initContainers:
        - name: wait
          image: busybox:1.36
          command: ["sh", "-c", "until wget -qO /dev/null -T 2 http://rates-api; do sleep 2; done"]
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
YAML
freeze h09a deploy/consumer hard-init "$SAME_SPEC"
freeze h09b deploy/rates-backend hard-init "$SAME_SPEC"
