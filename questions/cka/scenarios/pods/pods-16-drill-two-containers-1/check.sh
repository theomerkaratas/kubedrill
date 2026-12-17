source /questions/_shared/learn.sh
check "Both containers are there" is drpos16 pod/shop '{.spec.containers[*].name}' 'web logger'
