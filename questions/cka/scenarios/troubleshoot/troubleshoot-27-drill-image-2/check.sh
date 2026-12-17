source /questions/_shared/learn.sh
check "The image is right" is drtrt27 deploy/web '{.spec.template.spec.containers[0].image}' 'nginx:1.27-alpine'
check "The Pod is ready" is drtrt27 deploy/web '{.status.readyReplicas}' '1'
