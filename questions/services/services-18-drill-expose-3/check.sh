source /questions/_shared/learn.sh
check "Port is 8000" is drses18 service/cart '{.spec.ports[0].port}' '8000'
check "Target port is 80" is drses18 service/cart '{.spec.ports[0].targetPort}' '80'
