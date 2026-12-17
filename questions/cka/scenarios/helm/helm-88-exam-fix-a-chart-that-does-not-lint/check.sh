source /questions/_shared/exam.sh
run "The chart lints" 'helm lint /course/helm-88/chart'
run "Release gateway-ui is deployed" 'helm status gateway-ui -n hx-lint | grep -q deployed'
