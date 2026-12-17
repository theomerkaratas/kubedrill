source /questions/_shared/constraint.sh
fresh_ns billing
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: invoicer
  namespace: billing
spec:
  replicas: 1
  selector:
    matchLabels: {app: invoicer}
  template:
    metadata:
      labels: {app: invoicer}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
          env:
            - name: DB_HOST
              valueFrom:
                configMapKeyRef: {name: invoicer-config, key: DB_HOST}
YAML
freeze t03 deploy/invoicer billing "$SAME_SPEC"
