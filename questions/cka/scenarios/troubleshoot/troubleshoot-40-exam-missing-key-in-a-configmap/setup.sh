source /questions/_shared/exam.sh
fresh_ns tx-mailer
fresh_dir /course/troubleshoot-40
node_sh <<'KUBEDRILL_SETUP'
kubectl -n tx-mailer create configmap mailer-config --from-literal=SMTP_PORT=25
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: mailer, namespace: tx-mailer}
spec:
  selector:
    matchLabels: {app: mailer}
  template:
    metadata:
      labels: {app: mailer}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: app, image: "nginx:1.27-alpine", env: [{name: SMTP_HOST, valueFrom: {configMapKeyRef: {name: mailer-config, key: SMTP_HOST}}}]}
EOF
KUBEDRILL_SETUP
