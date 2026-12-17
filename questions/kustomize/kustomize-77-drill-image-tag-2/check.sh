source /questions/_shared/learn.sh
check "Image is nginx:1.25-alpine" is drkue77 deploy/web '{.spec.template.spec.containers[0].image}' 'nginx:1.25-alpine'
