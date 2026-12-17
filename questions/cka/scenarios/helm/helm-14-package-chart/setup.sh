kubectl delete namespace alerts --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/14'
put /course/14/notifier/Chart.yaml <<'EOF'
apiVersion: v2
name: notifier
description: Internal notification service
type: application
version: 1.3.0
appVersion: "1.27"
EOF
put /course/14/notifier/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
EOF
put /course/14/notifier/templates/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}
spec:
  replicas: {{ .Values.replicaCount }}
  selector:
    matchLabels:
      app: {{ .Release.Name }}
  template:
    metadata:
      labels:
        app: {{ .Release.Name }}
    spec:
      containers:
        - name: notifier
          image: {{ .Values.image }}
EOF
helm install notifier /course/14/notifier -n alerts --create-namespace
