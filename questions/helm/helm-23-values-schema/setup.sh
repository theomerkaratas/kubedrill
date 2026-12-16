kubectl delete namespace team-crux --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/23 && mkdir -p /course/23'
put /course/23/quota-api/Chart.yaml <<'EOF'
apiVersion: v2
name: quota-api
type: application
version: 1.0.0
EOF
put /course/23/quota-api/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
environment: dev
EOF
put /course/23/quota-api/templates/deployment.yaml <<'EOF'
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
put /course/23/quota-api/values.schema.json <<'EOF'
{
  "$schema": "https://json-schema.org/draft-07/schema#",
  "type": "object",
  "required": ["replicaCount", "environment"],
  "properties": {
    "replicaCount": {"type": "integer", "minimum": 1},
    "environment": {"enum": ["dev", "staging", "prod"]}
  }
}
EOF
put /course/23/values.yaml <<'EOF'
replicaCount: "two"
environment: production
EOF
