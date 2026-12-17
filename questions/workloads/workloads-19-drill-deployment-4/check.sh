source /questions/_shared/learn.sh
check "2 replicas" is drwos19 deploy/docs '{.spec.replicas}' '2'
check "Image is right" is drwos19 deploy/docs '{.spec.template.spec.containers[0].image}' 'nginx:1.27-alpine'
