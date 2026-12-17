kubectl delete namespace team-pavo --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/25 && mkdir -p /course/25'
put /course/25/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: reports
type: application
version: 1.0.0
EOF
put /course/25/chart/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
EOF
put /course/25/chart/templates/deployment.yaml <<'EOF'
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
        - name: web
          image: {{ .Values.image }}
          ports:
            - containerPort: 80
EOF
