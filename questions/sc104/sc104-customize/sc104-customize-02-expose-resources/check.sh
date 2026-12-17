source /questions/_shared/exam.sh
run "The default memory request is 32Mi" 'helm template web /course/sc104/customize/2/hello -s templates/deployment.yaml | grep -A3 "resources:" | grep -q "memory: 32Mi"'
run "A limit set by the user is rendered" 'helm template web /course/sc104/customize/2/hello -s templates/deployment.yaml --set resources.limits.cpu=123m | grep -q "cpu: 123m"'
run "The chart lints" 'helm lint /course/sc104/customize/2/hello'
