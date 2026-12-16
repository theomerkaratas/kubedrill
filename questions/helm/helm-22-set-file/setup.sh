kubectl delete namespace team-vela --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/22 && mkdir -p /course/22'
put /course/22/banner/Chart.yaml <<'EOF'
apiVersion: v2
name: banner
type: application
version: 1.0.0
EOF
put /course/22/banner/values.yaml <<'EOF'
replicaCount: 1
image: nginx:1.27-alpine
motd: ""
EOF
put /course/22/banner/templates/deployment.yaml <<'EOF'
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
put /course/22/banner/templates/configmap.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-motd
data:
  motd: {{ .Values.motd | quote }}
EOF
put /course/22/motd.txt <<'EOF'
Maintenance on Saturday, 02:00 to 04:00.
Deploys, rollbacks and restarts are frozen.
Questions go to support.
EOF
