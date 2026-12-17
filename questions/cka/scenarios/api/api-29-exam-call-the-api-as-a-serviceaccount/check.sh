source /questions/_shared/exam.sh
run "The response is the ConfigMap list" "grep -q ConfigMapList /course/api-29/configmaps.json && grep -q release-notes /course/api-29/configmaps.json"
