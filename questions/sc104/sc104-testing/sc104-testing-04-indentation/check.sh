source /questions/_shared/exam.sh
run "The chart renders" 'helm template web /course/sc104/testing/4/hello'
run "The limits are on the container" 'o=$(helm template web /course/sc104/testing/4/hello -s templates/deployment.yaml) && grep -q "^            limits:" <<<"$o"'
run "They still come from the values" 'o=$(helm template web /course/sc104/testing/4/hello -s templates/deployment.yaml --set resources.limits.memory=333Mi) && grep -q "memory: 333Mi" <<<"$o"'
