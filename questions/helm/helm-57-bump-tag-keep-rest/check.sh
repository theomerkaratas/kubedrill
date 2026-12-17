source /questions/_shared/learn.sh
check "Image is nginx:1.26-alpine" is hz57 deploy/app-hello '{.spec.template.spec.containers[0].image}' 'nginx:1.26-alpine'
check "Still 2 replicas" is hz57 deploy/app-hello '{.spec.replicas}' '2'
