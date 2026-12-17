source /questions/_shared/learn.sh
check "Port is 8888" is drses20 service/auth '{.spec.ports[0].port}' '8888'
check "Target port is 80" is drses20 service/auth '{.spec.ports[0].targetPort}' '80'
