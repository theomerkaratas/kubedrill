kubectl delete namespace team-kite --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/34 && mkdir -p /course/34'
put /course/34/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: feed-api
type: application
version: 1.0.0
EOF
put /course/34/chart/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
EOF
put /course/34/chart/templates/deployment.yaml <<'EOF'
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
helm install feed-api /course/34/chart -n team-kite --create-namespace --set replicaCount=3 --set-string banner=old --set-string owner=nobody --set-string experiment=b
