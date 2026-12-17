source /questions/_shared/learn.sh
check "Image is nginx:1.28-alpine" is drkue78 deploy/web '{.spec.template.spec.containers[0].image}' 'nginx:1.28-alpine'
