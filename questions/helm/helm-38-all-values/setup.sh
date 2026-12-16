kubectl delete namespace team-ibex --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/38 && mkdir -p /course/38'
put /course/38/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: scheduler
type: application
version: 1.0.0
EOF
put /course/38/chart/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
timezone: UTC
logFormat: json
EOF
put /course/38/chart/templates/deployment.yaml <<'EOF'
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
helm install scheduler /course/38/chart -n team-ibex --create-namespace --set timezone=Europe/Istanbul
on "$CONTROLPLANE" 'rm -rf /course/38/chart'
