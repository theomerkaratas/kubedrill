source /questions/_shared/exam.sh
run "helm lint passes" 'helm lint /course/sc104/testing/5/hello'
run "The name is hello" 'helm show chart /course/sc104/testing/5/hello | grep -qx "name: hello"'
run "The version is 1.4.0" 'helm show chart /course/sc104/testing/5/hello | grep -qx "version: 1.4.0"'
