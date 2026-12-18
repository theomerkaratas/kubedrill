source /questions/_shared/exam.sh
fresh_dir /course/sc104/templating/7
learn_chart /course/sc104/templating/7/hello
put /course/sc104/templating/7/hello/Chart.yaml <<'YAML'
apiVersion: v2
name: hello
description: A very small chart for learning Helm
version: 0.1.0
appVersion: "1.27-alpine"
YAML
put /course/sc104/templating/7/hello/values.yaml <<'YAML'
replicas: 1
message: hello
image:
  repository: nginx
  tag: ""
YAML
