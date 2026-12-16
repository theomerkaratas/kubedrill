kubectl delete namespace team-sphinx --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/32 && mkdir -p /course/32'
on "$CONTROLPLANE" 'rm -rf /tmp/lab32'
put /tmp/lab32/mystery/Chart.yaml <<'EOF'
apiVersion: v2
name: mystery
type: application
version: 1.0.0
EOF
put /tmp/lab32/mystery/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
EOF
put /tmp/lab32/mystery/templates/deployment.yaml <<'EOF'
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
put /tmp/lab32/mystery/Chart.yaml <<'EOF'
apiVersion: v2
name: mystery
type: application
version: 0.9.4
appVersion: "3.8.1"
EOF
on "$CONTROLPLANE" 'helm package /tmp/lab32/mystery -d /course/32 && rm -rf /tmp/lab32'
