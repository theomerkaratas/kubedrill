source /questions/_shared/exam.sh
helm uninstall crystal-web -n l-crystal 2>/dev/null || true
fresh_ns l-crystal
fresh_dir /course/sim-l/7
node_sh <<'SH'
d=$(mktemp -d)
mkdir -p $d/c/templates /course/sim-l/7/charts
printf 'replicas: 1
' > $d/c/values.yaml
cat > $d/c/templates/deploy.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}
spec:
  replicas: {{ .Values.replicas }}
  selector:
    matchLabels: {app: "{{ .Release.Name }}"}
  template:
    metadata:
      labels: {app: "{{ .Release.Name }}"}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
YAML
for v in 1.2.0 1.3.4 1.4.0; do
  printf 'apiVersion: v2
name: crystal
version: %s
' $v > $d/c/Chart.yaml
  helm package $d/c -d /course/sim-l/7/charts >/dev/null
done
helm install crystal-web /course/sim-l/7/charts/crystal-1.2.0.tgz -n l-crystal
rm -rf $d
SH
