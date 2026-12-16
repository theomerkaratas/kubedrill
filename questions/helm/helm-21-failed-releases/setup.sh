kubectl delete namespace lab21-a --ignore-not-found --timeout=120s
kubectl delete namespace lab21-b --ignore-not-found --timeout=120s
kubectl delete namespace lab21-c --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/21 && mkdir -p /course/21'
put /course/21/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: app
type: application
version: 1.0.0
EOF
put /course/21/chart/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
EOF
put /course/21/chart/templates/deployment.yaml <<'EOF'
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
helm install search /course/21/chart -n lab21-a --create-namespace --set image=nginx:does-not-exist --wait --timeout 15s || true
helm install gateway /course/21/chart -n lab21-b --create-namespace --wait --timeout 180s
helm install exporter /course/21/chart -n lab21-c --create-namespace --set image=nginx:also-missing --wait --timeout 15s || true
