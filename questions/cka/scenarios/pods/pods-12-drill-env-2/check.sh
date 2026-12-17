source /questions/_shared/learn.sh
check "PORT_NAME is http" is drpos12 pod/api '{.spec.containers[0].env[0].value}' 'http'
