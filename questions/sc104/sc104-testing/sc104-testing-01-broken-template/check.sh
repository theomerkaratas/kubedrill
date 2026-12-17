source /questions/_shared/exam.sh
run "The chart lints" 'helm lint /course/sc104/testing/1/hello'
run "Replicas still come from the values" 'helm template web /course/sc104/testing/1/hello --set replicas=7 -s templates/deployment.yaml | grep -q "replicas: 7"'
