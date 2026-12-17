source /questions/_shared/exam.sh
run "The values pass the schema" 'helm lint /course/sc104/testing/2/hello -f /course/sc104/testing/2/staging.yaml'
run "Two replicas" 'helm template web /course/sc104/testing/2/hello -f /course/sc104/testing/2/staging.yaml -s templates/deployment.yaml | grep -q "replicas: 2"'
run "Message staging" 'helm template web /course/sc104/testing/2/hello -f /course/sc104/testing/2/staging.yaml -s templates/configmap.yaml | grep -Eq "message: .?staging"'
run "The schema is unchanged" 'grep -q "\"minimum\": 1" /course/sc104/testing/2/hello/values.schema.json'
