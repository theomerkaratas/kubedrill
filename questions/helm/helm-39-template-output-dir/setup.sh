kubectl delete namespace team-emu --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/39 && mkdir -p /course/39'
put /course/39/storefront/Chart.yaml <<'EOF'
apiVersion: v2
name: storefront
type: application
version: 1.0.0
EOF
put /course/39/storefront/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
EOF
put /course/39/storefront/templates/deployment.yaml <<'EOF'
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
put /course/39/storefront/templates/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: {{ .Release.Name }}
spec:
  selector:
    app: {{ .Release.Name }}
  ports:
    - port: 80
EOF
