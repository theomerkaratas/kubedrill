source /questions/_shared/learn.sh
check "The image is nginx:1.28-alpine" is wl02 deployment/web '{.spec.template.spec.containers[0].image}' nginx:1.28-alpine
check "The rollout finished" kubectl -n wl02 rollout status deploy/web --timeout=90s
