source /questions/_shared/constraint.sh
fresh_ns analytics
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: reports
  namespace: analytics
spec:
  replicas: 1
  selector:
    matchLabels: {app: reports}
  template:
    metadata:
      labels: {app: reports}
    spec:
      terminationGracePeriodSeconds: 0
      nodeSelector: {kubedrill.io/disk: ssd}
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
YAML
freeze t02 deploy/reports analytics "$SAME_SPEC"
