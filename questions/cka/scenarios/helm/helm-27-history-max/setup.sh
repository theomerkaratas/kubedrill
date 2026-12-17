kubectl delete namespace team-lynx --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/27 && mkdir -p /course/27'
put /course/27/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: ticker
type: application
version: 1.0.0
EOF
put /course/27/chart/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
EOF
put /course/27/chart/templates/deployment.yaml <<'EOF'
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
helm install ticker /course/27/chart -n team-lynx --create-namespace
for i in 1 2 3 4 5; do helm upgrade ticker /course/27/chart -n team-lynx --set-string build=$i; done
