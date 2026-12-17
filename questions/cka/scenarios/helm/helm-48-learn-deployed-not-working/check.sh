source /questions/_shared/learn.sh
check "status.txt has what Helm reported" file_is /course/h48/status.txt deployed
check "The image is nginx:1.27-alpine" is h48 deployment/news-hello '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
check "The Pods are actually running" kubectl -n h48 rollout status deployment/news-hello --timeout=90s
