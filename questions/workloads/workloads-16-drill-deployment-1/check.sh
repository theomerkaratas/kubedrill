source /questions/_shared/learn.sh
check "3 replicas" is drwos16 deploy/web '{.spec.replicas}' '3'
check "Image is right" is drwos16 deploy/web '{.spec.template.spec.containers[0].image}' 'nginx:1.27-alpine'
