kubectl delete namespace warehouse --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/9'
put /course/9/inventory/Chart.yaml <<'EOF'
apiVersion: v2
name: inventory
description: Internal inventory frontend
type: application
appVersion: "1.27"
EOF
put /course/9/inventory/values.yaml <<'EOF'
replicaCount: 2
image:
  repository: nginx
  tagg: 1.27-alpine
EOF
put /course/9/inventory/templates/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}
  labels:
    app: {{ .Release.Name }}
spec:
  replicas: {{ .Values.replicaCount }
  selector:
    matchLabels:
      app: {{ .Release.Name }}
  template:
    metadata:
      labels:
        app: {{ .Release.Name }}
    spec:
      containers:
        - name: web
          image: "{{ .Values.image.repository }}:{{ required "image.tag is required" .Values.image.tag }}"
          ports:
            - containerPort: 80
EOF
