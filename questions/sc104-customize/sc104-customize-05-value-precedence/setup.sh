source /questions/_shared/exam.sh
d=/course/sc104/customize/5
fresh_dir $d
learn_chart $d/hello
put $d/base.yaml <<'YAML'
replicas: 2
message: base
image:
  tag: 1.26-alpine
YAML
put $d/prod.yaml <<'YAML'
replicas: 5
message: production
YAML
