source /questions/_shared/exam.sh
d=/course/sc104/testing/5
fresh_dir $d
learn_chart $d/hello
put $d/hello/Chart.yaml <<'YAML'
apiVersion: v7
name: hello
description: A very small chart for learning Helm
version: latest
YAML
