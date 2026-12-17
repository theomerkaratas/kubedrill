source /questions/_shared/exam.sh
d=/course/sc104/types/2
fresh_dir $d
learn_chart $d/hello
put $d/common/Chart.yaml <<'YAML'
apiVersion: v2
name: common
type: library
version: 0.1.0
YAML
put $d/common/templates/_labels.tpl <<'YAML'
{{- define "common.labels" -}}
team: platform
{{- end -}}
YAML
