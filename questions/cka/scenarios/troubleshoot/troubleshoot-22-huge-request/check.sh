source /questions/_shared/learn.sh
up() { kubectl -n ts22 rollout status deploy/web --timeout=20s; }
check "Deployment web is fully rolled out" up
check "CPU request is 100m" is ts22 deployment/web '{.spec.template.spec.containers[0].resources.requests.cpu}' '100m'
