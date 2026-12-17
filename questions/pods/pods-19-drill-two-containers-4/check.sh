source /questions/_shared/learn.sh
check "Both containers are there" is drpos19 pod/crm '{.spec.containers[*].name}' 'app agent'
