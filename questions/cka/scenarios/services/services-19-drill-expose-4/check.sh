source /questions/_shared/learn.sh
check "Port is 7070" is drses19 service/search '{.spec.ports[0].port}' '7070'
check "Target port is 80" is drses19 service/search '{.spec.ports[0].targetPort}' '80'
