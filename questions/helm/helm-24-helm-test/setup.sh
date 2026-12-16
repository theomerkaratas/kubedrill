kubectl delete namespace team-hydra --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/24 && mkdir -p /course/24'
put /course/24/status-api/Chart.yaml <<'EOF'
apiVersion: v2
name: status-api
type: application
version: 1.0.0
EOF
put /course/24/status-api/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
targetPort: 80
EOF
put /course/24/status-api/templates/deployment.yaml <<'EOF'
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
put /course/24/status-api/templates/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: {{ .Release.Name }}
spec:
  selector:
    app: {{ .Release.Name }}
  ports:
    - port: 80
      targetPort: {{ .Values.targetPort }}
EOF
put /course/24/status-api/templates/test.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: {{ .Release.Name }}-test
  annotations:
    helm.sh/hook: test
    helm.sh/hook-delete-policy: before-hook-creation
spec:
  restartPolicy: Never
  containers:
    - name: smoke
      image: busybox:1.36
      command: ["wget", "-q", "-T", "5", "-O", "/dev/null", "http://{{ .Release.Name }}"]
EOF
helm install status-api /course/24/status-api -n team-hydra --create-namespace --set targetPort=8080 --wait --timeout 180s
