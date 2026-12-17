kubectl delete namespace k-mail --ignore-not-found --timeout=120s
kubectl create namespace k-mail
on "$CONTROLPLANE" 'rm -rf /course/k22 && mkdir -p /course/k22'
put /course/k22/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: mailer
spec:
  replicas: 1
  selector:
    matchLabels:
      app: mailer
  template:
    metadata:
      labels:
        app: mailer
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
          envFrom:
            - secretRef:
                name: mail-creds
EOF
put /course/k22/smtp.env <<'EOF'
SMTP_USER=mailer
SMTP_PASSWORD=correct-horse
EOF
put /course/k22/kustomization.yaml <<'EOF'
namespace: k-mail
resources:
  - deployment.yaml
EOF
