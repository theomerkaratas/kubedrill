kubectl delete namespace webshop --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/15'
for chart in webshop cache; do
  version=1.0.0
  [ "$chart" = cache ] && version=0.2.0
  put /course/15/$chart/Chart.yaml <<EOF
apiVersion: v2
name: $chart
type: application
version: $version
EOF
  put /course/15/$chart/values.yaml <<'EOF'
image: nginx:1.27-alpine
EOF
  put /course/15/$chart/templates/deployment.yaml <<EOF
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}-$chart
spec:
  replicas: 1
  selector:
    matchLabels:
      app: {{ .Release.Name }}-$chart
  template:
    metadata:
      labels:
        app: {{ .Release.Name }}-$chart
    spec:
      containers:
        - name: $chart
          image: {{ .Values.image }}
EOF
done
