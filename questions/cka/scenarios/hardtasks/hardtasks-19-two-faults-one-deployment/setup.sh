source /questions/_shared/constraint.sh
fresh_dir /course/hard/19
fresh_ns hard-mailer
kubectl -n hard-mailer create secret generic smtp --from-literal=smtp-password=lab-only-value
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: mailer
  namespace: hard-mailer
spec:
  replicas: 1
  selector:
    matchLabels: {app: mailer}
  template:
    metadata:
      labels: {app: mailer}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36-nonexistent
          command: [sleep, 1d]
          env:
            - name: SMTP_PASSWORD
              valueFrom:
                secretKeyRef: {name: smtp, key: password}
YAML
freeze h19s secret/smtp hard-mailer '{.metadata.uid} {.data}'
freeze h19d deploy/mailer hard-mailer '{.metadata.uid}'
