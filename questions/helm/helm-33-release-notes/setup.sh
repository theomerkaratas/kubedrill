kubectl delete namespace team-orca --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/33 && mkdir -p /course/33'
put /course/33/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: console
type: application
version: 1.0.0
EOF
put /course/33/chart/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
adminPort: 9000
EOF
put /course/33/chart/templates/deployment.yaml <<'EOF'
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
put /course/33/chart/templates/NOTES.txt <<'EOF'
Thank you for installing {{ .Chart.Name }}.
The admin page is at http://{{ .Release.Name }}.internal:{{ .Values.adminPort }}/admin
EOF
helm install console /course/33/chart -n team-orca --create-namespace --set adminPort=7443
on "$CONTROLPLANE" 'rm -rf /course/33/chart'
