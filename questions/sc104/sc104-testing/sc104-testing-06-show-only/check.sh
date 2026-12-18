source /questions/_shared/exam.sh
run "The file has the ConfigMap of demo" 'grep -q "name: demo-hello" /course/sc104/testing/6/configmap.yaml && grep -q "kind: ConfigMap" /course/sc104/testing/6/configmap.yaml'
run "The message is hi" 'grep -q "message: \"hi\"" /course/sc104/testing/6/configmap.yaml'
run "Nothing else is in the file" '! grep -q -E "kind: (Deployment|Service)" /course/sc104/testing/6/configmap.yaml'
run "The chart is unchanged" 'grep -qx "message: hello" /course/sc104/testing/6/hello/values.yaml'
