source /questions/_shared/exam.sh
d=/course/sc104/dependencies/4
fresh_dir $d
put $d/cache/Chart.yaml <<'YAML'
apiVersion: v2
name: cache
version: 0.1.0
YAML
put $d/cache/templates/configmap.yaml <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-{{ .Chart.Name }}
YAML
put $d/app/Chart.yaml <<'YAML'
apiVersion: v2
name: app
version: 0.1.0
YAML
