source /questions/_shared/exam.sh
fresh_ns e-notify
kubectl -n e-notify create configmap notifier-config --from-literal=SMTP_PORT=587
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: notifier, namespace: e-notify}
spec:
  replicas: 1
  selector: {matchLabels: {app: notifier}}
  template:
    metadata: {labels: {app: notifier}}
    spec:
      containers:
        - name: notifier
          image: nginx:1.27-alpine
          env:
            - name: SMTP_HOST
              valueFrom:
                configMapKeyRef: {name: notifier-config, key: SMTP_HOST}
YAML
