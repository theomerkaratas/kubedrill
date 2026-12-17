source /questions/_shared/learn.sh
check "Both containers are there" is drpos20 pod/docs '{.spec.containers[*].name}' 'server watcher'
