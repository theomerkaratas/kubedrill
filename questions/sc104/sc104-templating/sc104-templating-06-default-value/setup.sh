source /questions/_shared/exam.sh
fresh_dir /course/sc104/templating/6
learn_chart /course/sc104/templating/6/hello
put /course/sc104/templating/6/hello/templates/info.yaml <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-info
data:
  owner: {{ .Values.owner }}
YAML
