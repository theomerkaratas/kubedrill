source /questions/_shared/learn.sh
check "4 replicas" is drwos18 deploy/cart '{.spec.replicas}' '4'
check "Image is right" is drwos18 deploy/cart '{.spec.template.spec.containers[0].image}' 'nginx:1.27-alpine'
