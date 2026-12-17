source /questions/_shared/exam.sh
run "It contains the ConfigMap" "grep -q 'kind: ConfigMap' /course/helm-99/configmap.yaml && grep -q review-me /course/helm-99/configmap.yaml"
run "It contains nothing else" "! grep -Eq 'kind: (Deployment|Service)' /course/helm-99/configmap.yaml"
