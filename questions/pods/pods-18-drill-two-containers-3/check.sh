source /questions/_shared/learn.sh
check "Both containers are there" is drpos18 pod/wiki '{.spec.containers[*].name}' 'pages backup'
