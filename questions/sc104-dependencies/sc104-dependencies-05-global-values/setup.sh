source /questions/_shared/exam.sh
d=/course/sc104/dependencies/5
fresh_dir $d
put $d/app/Chart.yaml <<'YAML'
apiVersion: v2
name: app
version: 0.1.0
YAML
put $d/app/values.yaml <<'YAML'
{}
YAML
put $d/app/templates/configmap.yaml <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-app
data:
  region: unknown
YAML
put $d/app/charts/api/Chart.yaml <<'YAML'
apiVersion: v2
name: api
version: 0.1.0
YAML
put $d/app/charts/api/templates/configmap.yaml <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-api
data:
  region: unknown
YAML
