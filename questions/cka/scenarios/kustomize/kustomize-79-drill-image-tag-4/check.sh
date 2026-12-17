source /questions/_shared/learn.sh
check "Image is nginx:1.27.2-alpine" is drkue79 deploy/web '{.spec.template.spec.containers[0].image}' 'nginx:1.27.2-alpine'
