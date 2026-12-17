source /questions/_shared/exam.sh
run "The cache message is warm" 'helm template web /course/sc104/dependencies/3/hello -s charts/cache/templates/configmap.yaml | grep -Eq "message: .?warm"'
run "The cache has 2 replicas" 'helm template web /course/sc104/dependencies/3/hello -s charts/cache/templates/deployment.yaml | grep -q "replicas: 2"'
run "The parent still says hello" 'helm template web /course/sc104/dependencies/3/hello -s templates/configmap.yaml | grep -Eq "message: .?hello"'
run "The subchart source is untouched" 'grep -qx "message: hello" /course/sc104/dependencies/3/cache/values.yaml'
