source /questions/_shared/exam.sh
run "Release worker is deployed" 'helm status worker -n hx-opt | grep -q deployed'
gone "No Service was created" hx-opt service/worker-hello
run "By default the Service is rendered" "helm template x /course/helm-94/chart | grep -q 'kind: Service'"
