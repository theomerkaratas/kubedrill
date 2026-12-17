source /questions/_shared/learn.sh
check "2 replicas" is drwos17 deploy/api '{.spec.replicas}' '2'
check "Image is right" is drwos17 deploy/api '{.spec.template.spec.containers[0].image}' 'nginx:1.27-alpine'
