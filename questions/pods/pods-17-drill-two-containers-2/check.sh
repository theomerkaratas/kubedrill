source /questions/_shared/learn.sh
check "Both containers are there" is drpos17 pod/blog '{.spec.containers[*].name}' 'site sync'
