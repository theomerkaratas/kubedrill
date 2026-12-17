source /questions/_shared/exam.sh
run "The file has the Deployment with 4 replicas" "grep -q 'name: preview-hello' /course/helm-84/rendered.yaml && grep -q 'replicas: 4' /course/helm-84/rendered.yaml"
run "No release was installed" '[ -z "$(helm list -n hx-render -a -q)" ]'
