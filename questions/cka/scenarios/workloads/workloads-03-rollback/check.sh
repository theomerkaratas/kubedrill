source /questions/_shared/learn.sh
check "The image is nginx:1.27-alpine again" is wl03 deployment/web '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
check "The Deployment is healthy" kubectl -n wl03 rollout status deploy/web --timeout=90s
