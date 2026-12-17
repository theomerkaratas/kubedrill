source /questions/_shared/learn.sh
check "Image is nginx:1.26.1-alpine" is drkue80 deploy/web '{.spec.template.spec.containers[0].image}' 'nginx:1.26.1-alpine'
