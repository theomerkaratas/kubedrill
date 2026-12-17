source /questions/_shared/learn.sh
up() { kubectl -n ts21 rollout status deploy/web --timeout=20s; }
check "Deployment web is fully rolled out" up
check "It runs the intended image" is ts21 deployment/web '{.spec.template.spec.containers[0].image}' 'nginx:1.27-alpine'
