source /questions/_shared/exam.sh
run "common is a declared dependency" 'grep -q "name: common" /course/sc104/types/2/hello/Chart.yaml'
run "The dependency is vendored" 'test -f /course/sc104/types/2/hello/charts/common-0.1.0.tgz'
run "The template uses include" 'grep -q "include \"common.labels\"" /course/sc104/types/2/hello/templates/configmap.yaml'
run "The ConfigMap carries team: platform" 'helm template web /course/sc104/types/2/hello -s templates/configmap.yaml | grep -A1 "labels:" | grep -q "team: platform"'
