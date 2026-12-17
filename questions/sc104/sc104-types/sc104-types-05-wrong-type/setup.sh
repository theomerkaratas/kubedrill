source /questions/_shared/exam.sh
d=/course/sc104/types/5
fresh_dir $d
learn_chart $d/hello
put $d/hello/Chart.yaml <<'YAML'
apiVersion: v2
name: hello
description: A very small chart for learning Helm
type: library
version: 0.1.0
appVersion: "1.0"
YAML
