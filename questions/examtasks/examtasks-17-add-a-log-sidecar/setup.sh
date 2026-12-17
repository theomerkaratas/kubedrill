source /questions/_shared/constraint.sh
fresh_ns orders
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: processor
  namespace: orders
spec:
  replicas: 1
  selector:
    matchLabels: {app: processor}
  template:
    metadata:
      labels: {app: processor}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: ["sh", "-c", "while true; do echo order received >> /var/log/app/orders.log; sleep 2; done"]
          volumeMounts:
            - {name: logs, mountPath: /var/log/app}
      volumes:
        - name: logs
          emptyDir: {}
YAML
kubectl -n orders rollout status deploy/processor --timeout=180s
freeze t17 deploy/processor orders '{.metadata.uid} {.spec.template.spec.containers[?(@.name=="main")]} {.spec.template.spec.volumes}'
