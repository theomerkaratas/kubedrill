source /questions/_shared/exam.sh
helm uninstall palette-app -n h-palette 2>/dev/null || true
fresh_ns h-palette
fresh_dir /course/sim-h/5
put /course/sim-h/5/chart/Chart.yaml <<'YAML'
apiVersion: v2
name: palette
version: 0.3.0
appVersion: "1.25.0"
YAML
put /course/sim-h/5/chart/values.yaml <<'YAML'
replicas: 1
serviceType: ClusterIP
YAML
put /course/sim-h/5/chart/templates/deployment.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}
spec:
  replicas: {{ .Values.replicas }}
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
          image: nginx:1.27-alpine
YAML
put /course/sim-h/5/chart/templates/service.yaml <<'YAML'
apiVersion: v1
kind: Service
metadata:
  name: {{ .Release.Name }
spec:
  type: {{ .Value.serviceType }}
  selector:
    app: {{ .Release.Name }}
  ports:
    - port: 80
YAML
