source /questions/_shared/exam.sh
d=/course/sc104/testing/2
fresh_dir $d
learn_chart $d/hello
put $d/hello/values.schema.json <<'JSON'
{
  "$schema": "https://json-schema.org/draft-07/schema#",
  "type": "object",
  "properties": {
    "replicas": {"type": "integer", "minimum": 1},
    "message": {"type": "string"}
  }
}
JSON
put $d/staging.yaml <<'YAML'
replicas: two
message: staging
YAML
