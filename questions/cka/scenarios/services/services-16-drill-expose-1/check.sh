source /questions/_shared/learn.sh
check "Port is 8080" is drses16 service/web '{.spec.ports[0].port}' '8080'
check "Target port is 80" is drses16 service/web '{.spec.ports[0].targetPort}' '80'
