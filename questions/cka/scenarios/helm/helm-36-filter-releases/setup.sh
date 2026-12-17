kubectl delete namespace lab36 --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/36 && mkdir -p /course/36'
put /course/36/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: app
type: application
version: 1.0.0
EOF
put /course/36/chart/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
EOF
put /course/36/chart/templates/deployment.yaml <<'EOF'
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
for r in tmp-login tmp-search tmp-cart frontend api-tmp-proxy; do helm install $r /course/36/chart -n lab36 --create-namespace; done
