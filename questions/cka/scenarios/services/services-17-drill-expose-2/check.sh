source /questions/_shared/learn.sh
check "Port is 9000" is drses17 service/api '{.spec.ports[0].port}' '9000'
check "Target port is 80" is drses17 service/api '{.spec.ports[0].targetPort}' '80'
