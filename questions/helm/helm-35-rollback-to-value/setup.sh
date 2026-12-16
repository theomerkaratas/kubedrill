kubectl delete namespace team-gecko --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/35 && mkdir -p /course/35'
put /course/35/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: homepage
type: application
version: 1.0.0
EOF
put /course/35/chart/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
color: white
EOF
put /course/35/chart/templates/deployment.yaml <<'EOF'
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
put /course/35/chart/templates/theme.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-theme
data:
  color: {{ .Values.color | quote }}
EOF
helm install homepage /course/35/chart -n team-gecko --create-namespace --set color=red
for color in blue green yellow purple; do helm upgrade homepage /course/35/chart -n team-gecko --set color=$color; done
