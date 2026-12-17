source /questions/_shared/exam.sh
for r in j-team-red:lantern j-team-green:beacon j-team-blue:torch; do helm uninstall ${r##*:} -n ${r%%:*} 2>/dev/null || true; done
fresh_ns j-team-red; fresh_ns j-team-green; fresh_ns j-team-blue
fresh_dir /course/sim-j/2
node_sh <<'SH'
mkdir -p /course/sim-j/2/chart/templates
printf 'apiVersion: v2
name: worker
version: 0.1.0
' > /course/sim-j/2/chart/Chart.yaml
printf 'image: busybox:1.36
' > /course/sim-j/2/chart/values.yaml
cat > /course/sim-j/2/chart/templates/deploy.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}
spec:
  selector:
    matchLabels: {app: "{{ .Release.Name }}"}
  template:
    metadata:
      labels: {app: "{{ .Release.Name }}"}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: worker
          image: {{ .Values.image }}
          command: [sleep, infinity]
YAML
helm install lantern /course/sim-j/2/chart -n j-team-red
helm install beacon /course/sim-j/2/chart -n j-team-green --set image=busybox:1.31
helm install torch /course/sim-j/2/chart -n j-team-blue
rm -rf /course/sim-j/2/chart
SH
