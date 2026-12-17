source /questions/_shared/learn.sh
check "5 replicas" is drwos20 deploy/status '{.spec.replicas}' '5'
check "Image is right" is drwos20 deploy/status '{.spec.template.spec.containers[0].image}' 'nginx:1.27-alpine'
