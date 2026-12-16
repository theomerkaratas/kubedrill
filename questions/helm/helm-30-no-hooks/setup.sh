kubectl delete namespace team-aquila --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/30 && mkdir -p /course/30'
put /course/30/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: checkout
type: application
version: 1.0.0
EOF
put /course/30/chart/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
EOF
put /course/30/chart/templates/deployment.yaml <<'EOF'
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
put /course/30/chart/templates/migrate.yaml <<'EOF'
apiVersion: batch/v1
kind: Job
metadata:
  name: {{ .Release.Name }}-migrate
  annotations:
    helm.sh/hook: pre-upgrade
    helm.sh/hook-delete-policy: before-hook-creation
spec:
  backoffLimit: 0
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: migrate
          image: busybox:1.36
          command: ["sh", "-c", "echo cannot reach database; exit 1"]
EOF
helm install checkout /course/30/chart -n team-aquila --create-namespace
