source /questions/_shared/exam.sh
fresh_ns d-orders
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: orders, namespace: d-orders}
spec:
  replicas: 1
  strategy: {type: Recreate}
  selector: {matchLabels: {app: orders}}
  template:
    metadata: {labels: {app: orders}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: app
          image: busybox:1.36
          command: [sh, -c, 'mkdir -p /var/log/app; while true; do echo "order received" >> /var/log/app/orders.log; sleep 2; done']
YAML
